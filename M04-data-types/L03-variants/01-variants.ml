(* 
Variants (sum types)
--------------------

Tuples and records express _and_: 
- a 2D point has an `x` _and_ a `y`; 
-a person has a name _and_ an age _and_ an email.

Variants express _or_: 
- a `shape` is a circle _or_ a square _or_ a rectangle; 
- the result of parsing is a success _or_ a failure; 
- a value in an arithmetic expression is a number _or_ a sum _or_ a product.

The name _variant_ refers to the fact that a value of a variant type _varies_
between several possibilities. The names _sum type_ and _disjoint union_ refer
to the underlying set theory: the set of values of a variant is the disjoint
union of the sets of values of its alternatives. 

Most useful data types combine both: variants for the _kinds_, records/tuples
for the data inside each kind.

The two names you will hear most often in practice are _variant_ (OCaml's term)
and _tagged union_ (the implementation view: each value carries a tag identifying
which alternative it is, plus the payload data for that alternative). _Algebraic
data type_ is the umbrella term that combines variants and records.

If you have used C, the closest analogue is `enum` plus a tagged `union` plus
the programmer discipline to keep the tag and the union consistent. If you have
used Rust, the same idea appears as `enum`; if you have used Java with sealed
interfaces or Kotlin with sealed classes, the same idea appears there too. Each
of these is following the lead of the ML family, where variants have been
around since the 1970s.
*)
