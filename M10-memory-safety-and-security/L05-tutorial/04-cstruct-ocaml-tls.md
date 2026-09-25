A refinement: `Cstruct` and `ocaml-tls`
=======================================

The OCaml ecosystem has `Cstruct` for typed slicing of binary buffers; 
`Cstruct.sub` has the same bounds-check semantics as `Bytes.sub`. 

The production OCaml TLS implementation, `ocaml-tls`, uses `Cstruct` throughout.
It has not had Heartbleed-class bugs, and cannot, because the underlying APIs
do not permit them.

At the FFI boundary
-------------------

Most OCaml programs that talk TLS either use the pure-OCaml stack or call
OpenSSL through the FFI. The bounds-check safety holds on the OCaml side; at
the FFI boundary it is only as good as the wrapper. A binding that hands an
unchecked length to a C `memcpy` has the original Heartbleed bug on the C side.
The defence is to slice on the OCaml side (`Bytes.sub`, which checks) _before_
the call, so the C side receives a buffer that is already the right size.
