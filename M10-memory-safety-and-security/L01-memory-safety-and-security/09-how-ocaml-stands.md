How OCaml stands, and safety by design
======================================

Every bug in this lecture is impossible in safe OCaml, by construction. There is
no `free`, so use-after-free and double-free cannot be written. Indexing a
`string`, `bytes`, or `array` is bounds-checked and raises `Invalid_argument`
rather than walking off the end. Every binding is initialised at the point of
binding, so there is no uninitialised read. 

This is the security-flavoured version of the argument from the earlier "why
functional programming" lecture: pure functions and immutable data eliminate
whole categories of bugs not by being careful but by removing the means to write
them.

Here we eliminate UAF by removing `free`, overflow by mandating a bounds check,
uninitialised reads by requiring binding-time initialisation. We do not need to
be careful; we need the unsafe operation to be un-writable.

