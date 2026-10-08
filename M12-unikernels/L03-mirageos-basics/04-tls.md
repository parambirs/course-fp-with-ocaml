TLS as rigorous engineering
===========================

Of all the libraries on the list in the previous document, the one that best
illustrates the ambition of the MirageOS project is the TLS implementation.
TLS is notoriously hard to implement correctly.

The MirageOS TLS implementation was published at USENIX Security in 2015, under
the title _Not-quite-so-broken TLS: lessons in re-engineering a security protocol
specification and implementation._ The paper's _engineering_ approach is worth
describing here.

Three properties of the OCaml-TLS stack stand out:

1. __Same pure code generates test oracles, verifies against real-world TLS
  traces, and serves as the real implementation.__ In the conventional setup,
  the production implementation is one codebase and the testing infrastructure
  is another; mismatches between the two are how the production code drifts away
  from the spec. In OCaml-TLS, the state-machine code is purely functional, and
  the same functions are used to (a) drive the production server, (b) generate
  test inputs, and (c) validate against recorded traces from other TLS stacks.
  The lack of side effects in the core makes this consolidation possible.

2. __A clean-slate crypto stack, now with machine-checked primitives.__ The 2015
  paper built on `nocrypto`, a from-scratch OCaml cryptography library written 
  for this stack. Its successor, __mirage_crypto__, is what MirageOS ships today,
  and it raises the bar. The constant-time arithmetic that underpins elliptic-
  curve operations is notoriously fiddly. Fiat-Crypto is a project that _proves_, 
  in the Rocq proof assistant, that the code implementing these primitives 
  matches a mathematical specification, and then _extracts_ the verified C 
  automatically. mirage-crypto uses these extracted primitives for its elliptic 
  curve. The trust story for that core is no longer "we audited the C very 
  carefully"; it is "we have a machine-checked proof."

3. __Strong types track state-machine validity.__ TLS has a state machine with
  dozens of states and constrained transitions. In OCaml-TLS, those states are
  encoded as variant types, and the compiler refuses to let the implementation
  enter an invalid state. Whole categories of "state confusion" CVEs (a category
  that has affected OpenSSL multiple times) cannot occur.

The combined picture is that OCaml-TLS is what you get when you take the 
engineering principles of this whole course (memory safety, exhaustive pattern
matching, pure functions, strong types, verified critical pieces) and apply them
to the production implementation of a security protocol.
