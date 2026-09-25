We can build the same over-read
===============================

The miniature C program `heartbleed_mini.c` mirrors the structure of the real
handler: a `receive_heartbeat` function reads a request buffer, interprets it
as a heartbeat (a type byte, a two-byte length, then the payload), and echoes
`payload_len` bytes back, never checking that the request actually carried that
many:

```c
unsigned char *receive_heartbeat(unsigned char *request, int received, int *resp_len) {
    unsigned char *server_mem = malloc(64);
    memcpy(server_mem, request, received);              // the request
    strcpy((char *)server_mem + 16, "TLS-PRIVATE-KEY"); // server's secret, nearby

    int payload_len = n2s(server_mem + 1);    // attacker-controlled
    // THE BUG: payload_len is never checked against `received`.
    unsigned char *response = malloc(payload_len);
    memcpy(response, server_mem + 3, payload_len);  // reads past the request
    *resp_len = payload_len;
    return response;
}
```

The attacker sends a tiny request: a type byte, a length field claiming 48, and
one real payload byte (`h`). The secret is not in the request; it lives in the
_server's_ memory, next to where the request landed. `memcpy` copies all 48
claimed bytes: the one real byte, then whatever sits next to it on the server.
`response`, sent back to the attacker, now carries the secret. 

Run it:
```
> ./heartbleed_mini 
request carried 1 real payload byte, claimed 48
echoed back: h............TLS-PRIVATE-KEY....................
```
- `receive_heartbeat` trusts the claimed length (48), not the 1 byte received.
- The copy reads past the payload; adjacent memory is echoed back.
