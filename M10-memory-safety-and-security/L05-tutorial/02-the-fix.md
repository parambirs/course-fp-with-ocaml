The exploit, and the fix
========================

The real exploit: open a legitimate TLS connection, send a heartbeat with
`payload = 65535` and one real byte, receive ~64KB of server memory, repeat.
Observed leaks included TLS private keys (with which an attacker can decrypt
captured traffic and impersonate the server), session tokens, passwords, and
log buffers. The attacker did not choose what they got; they got whatever was
adjacent, and over millions of requests that is a lot.

The official fix (OpenSSL commit 96db9023) was a length comparison:
```c
if (1 + 2 + payload + 16 > s->s3->rrec.length)
    return 0;   /* discard the malformed request */
```
It checks that the incoming record is at least big enough to hold what the 
length field claims; if not, the handler refuses. The out-of-bounds read never
happens.

_In C, every memory access needs a length check, every check is the programmer's
responsibility, and any one can be forgotten on any line._
