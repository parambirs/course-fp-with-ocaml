Locality: safe stack allocation
===============================

This module is about __OxCaml__, an open-source fork of the OCaml compiler
(built at Jane Street). It is a strict superset: every OCaml program is already
a valid OxCaml program. What it adds falls in two camps. One is __control__
over performance: where a value is allocated, how it is laid out in memory. The
other is __safety__: ruling out data races and tightening memory safety. Both
are delivered by a single new ingredient, __modes__.

A __mode__ tracks not _what_ a value is but _how_ it may be used: whether it may
escape a scope, whether it has been aliased, whether it may cross a domain
boundary. Types and modes are complementary. Where OCaml's types reject `"x" + 1`,
OxCaml's modes reject, for example, a plain `ref` being read and written by two
domains at once. 

A mode is _orthogonal to the type_: it is not part of the type definition, so
the same type can appear at different modes in different places (a `t` and a
`t @ local` are one type at two modes), and the compiler checks different rules.

__Locality__ mode makes stack allocation safe.

Why put it in the type system
-----------------------------

- Zero runtime cost: no flag, no branch, no allocation.
- Caught at compile time, not on the bad input in production.
    - a test checks the runs its generator produces: sampled evidence.
    - a mode proof covers every run.
- Modular: the signature is the contract.

OxCaml modes' features
----------------------

- Locality: Values that must not escape; stack allocation.
- Uniqueness: The only reference; safe `free`.
- Linearity: Use at most once; safe `close`.
- Contention: How a shared value may be accessed.
- Portability: What may cross a domain boundary.
