What ships with MirageOS
========================

Every piece of functionality the application needs has to come from an OCaml
library inside the binary. Roughly catalogued, the available libraries are:

- __Network:__ Ethernet, IP (v4 and v6), UDP, TCP, HTTP 1.0 / 1.1 / 2.0, ALPN,
  DNS, ARP, DHCP, SMTP, IRC, Cap'n Proto, email parsing.
- __Storage:__ Block-device drivers, RAM disks, the QCow virtual-disk format,
  B-trees, VHD, Zlib, gzip, lzo, git, tar, FAT32.
- __Data structures:__ LRU caches, Rabin's fingerprint, Bloom filters, adaptive
  radix trees, discrete interval encoding trees.
- __Security:__ X.509 certificate parsing, ASN.1, TLS, SSH.
- __Crypto:__ Hashes and checksums (SHA-1, SHA-2, SHA-3, MD5, Blake2), ciphers
  (AES, 3DES, RC4, ChaCha20/Poly1305), AEAD primitives (AES-GCM, AES-CCM), 
  public-key (RSA, DSA, DH), the Fortuna PRNG.

Almost all of this is __implemented in OCaml.__ The few exceptions are 
performance-critical low-level routines (constant-time AES, for example) which
are either written in carefully audited C, or extracted from formally verified
Rocq (formerly Coq) sources. For an application like a HTTPS web server, _every
layer from the Ethernet frame parser up to the HTTP response writer is OCaml._
There is no `libssl`, `libcurl`, `glibc`.

