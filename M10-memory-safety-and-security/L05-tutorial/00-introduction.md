Tutorial: walking Heartbleed end to end
=======================================

Heartbleed, CVE-2014-0160 was a 2014 OpenSSL bug. OpenSSL ran on roughly two-
thirds of the web's servers at the time, and the vulnerable releases (1.0.1
through 1.0.1f) exposed an estimated 17 percent of TLS-enabled web servers,
around half a million machines (Netcraft, April 2014). 

It is the best-documented memory-safety incident in computing history. The bug
is two lines of code, the exploit is one paragraph, the fix is a single length
comparison, and the OCaml equivalent of the same handler, written with the 
standard `Bytes` API, is _structurally incapable_ of the same bug. The bounds
check is mandatory; the out-of-bounds bytes are never read.

The TLS heartbeat extension
---------------------------

TLS is the protocol behind every HTTPS URL. In 2012 the standards committee
added a _heartbeat_ extension (RFC 6520): long-lived TLS connections sometimes
go quiet, and middleboxes drop them during the silence, so either side may send
a small message asking the peer to echo it back, as a liveness check. 

A hearbeat _request_ carries a type byte, a two-byte _payload length_, the
_payload_ of that length, and at least 16 bytes of padding; the _response_
echoes the payload. The whole exchange runs inside the existing encrypted
channel.

              +--------+----------+--------------------+---------+ 
    request   |  type  |  length  |      payload       | padding |
              +--------+----------+--------------------+---------+
                1 byte    2 bytes      length bytes       >= 16
                                            ^
                                            |
                                  +--------------------+
    response                      |same payload, echoed|
                                  +--------------------+
    "Send back these length bytes." The server must trust only what it received  

The OpenSSL code, abbreviated
-----------------------------

`p` is the cursor in the incoming request; `payload` is a number supplied by the
peer; `pl` remembers where the actual payload bytes start; and `bp` is the cursor
in the outgoing response. The helper `n2s` reads a two-byte number, `s2n` writes
one, and `memcpy(destination, source, count)` copies exactly `count` bytes.

```c
hbtype = *p++;
n2s(p, payload);          // read 2-byte length
pl = p;                   // pointer to payload

unsigned char *buffer = OPENSSL_malloc(1 + 2 + payload + padding);
unsigned char *bp = buffer;
*bp++ = TLS1_HB_RESPONSE;
s2n(payload, bp);         // write 2-byte length
memcpy(bp, pl, payload);  // copy payload bytes
```

The handler reads the two-byte `payload` length, allocates a response of that
size, and copies `payload` bytes from the incoming record into it. The bug is in
the `memcpy`: it uses the peer-controlled `payload` value as the copy length
_without checking that the incoming record actually contains that many bytes_.

If the attacker sends one byte of payload but declares `payload = 65535`, the
`memcpy` reads 65535 bytes starting at `pl`: the first from the legitimate
payload, the next 65534 from whatever lives in memory after the record. That is
the server's working memory: session keys, the certificate's private key, other
connections' data, log buffers. The handler then sends the whole buffer back.

The bug is an _out-of-bounds read_ (the read side of buffer overflow), CWE-126.

The bug, in two lines
---------------------

```c
n2s(p, payload);          // peer-controlled length, 0..65535
memcpy(bp, pl, payload);  // copies payload bytes from the record
```

- No check that the incoming record is at least `payload` bytes
