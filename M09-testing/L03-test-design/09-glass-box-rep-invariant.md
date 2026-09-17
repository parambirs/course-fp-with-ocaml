Glass-box and the rep invariant
===============================

For data abstractions, the _representation invariant_ is a boundary-drawing
device of the best kind: it was written by the implementer to describe exactly
which concrete values are delicate.

Take the canonical-form `Rational_canon`: its RI demands a positive denominator
and lowest terms, and its `norm` helper has distinct things to do depending on
the input. Each is a glass-box region: a negative denominator (the sign must
migrate to the numerator), a common factor (the gcd division must fire), a
zero numerator (`gcd 0 q` is `q`; does normalising `0/7` produce `0/1`?).
