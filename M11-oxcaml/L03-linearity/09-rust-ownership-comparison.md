A brief comparison to Rust's ownership
======================================

Rust's ownership model is, in a precise sense, an affine type system in disguise
(moved values may also simply be dropped). When a Rust function takes ownership
of a value (`fn f(x: T)`), the value is "moved" into the function; the caller
cannot use the original binding afterward. Rust's compiler tracks this just like
OxCaml's compiler tracks `once`.

The differences are mostly cosmetic. Rust packages ownership into the type 
itself: a `Box<T>` and a `&T` are different types. OxCaml factors ownership out
into a separate _mode_: a `t` and a `t @ once` are the _same type_ used at
different modes. The factoring matters for backwards compatibility (an OxCaml
program can use a value at `many` or `once` depending on context, without 
changing the type) and for expressing more flexible policies.

The other difference: Rust has _exactly one_ axis (ownership + borrowing).
OxCaml has five. Rust's single axis is opinionated and well-integrated; OxCaml's
factoring gives more design freedom, at the cost of more axes to remember.

The _intuition_ you build for linearity here transfers to Rust if you ever read
Rust code. The "this value moves; you can't use it twice" mental model is the
same.

Linearity ≈ Rust's move semantics
---------------------------------

  Rust                                    OxCaml
  ----                                    ------
`fn f(x: T)` moves `x`              `f : t @ once -> ...` consumes `t`
`x` cannot be used after the move   binding cannot be referenced after consumption
One axis (ownership + borrowing)    Five axes; linearity is one of them
