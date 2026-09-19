Part 1: the specification
=========================

For `eval` the whole contract is short, but two of its clauses take a real
decision, and writing them down is what surfaces the decision.

```ocaml
(** [eval e] is the value of the arithmetic expression [e],
    where [Num n] is [n] and [Add], [Sub], [Mul], [Div]
    denote IEEE-754 float +. , -. , *. and /. on the values
    of their sub-expressions.
    [eval] never raises: division by zero follows float
    semantics ([1/0] is [infinity], [0/0] is [nan]).
    Example: [eval (Mul (Add (Num 1., Num 2.),
                         Sub (Num 4., Num 0.5))) = 10.5]. *)
val eval : expr -> float
```

The first decision is hiding in the words "IEEE-754": the spec commits `eval` to
float arithmetic. The second is that there isn't any raises clause: dividing by
zero is _defined_ behaviour here (`infinity`), not an error. A different contract
(raise, or return an `option`) would be legitimate; this one was chosen.

The spec, and the cases it applies
----------------------------------

"[eval e] is the value of [e] under IEEE-754 float arithmetic; never raises; division by zero follows float semantics."

Region                  Representative case
------                  -------------------
the leaf (base case)    `Num 3.0`
each operator, once     `Add`, `Sub`, `Mul`, `Div` of two leaves
asymmetric operands     `Sub (Num 2., Num 3.)`, not `3 - 3`
recursion (glass-box)   a two-level nested tree
the div-by-zero clause  `Div (Num 1., Num 0.)` is `infinity`

- One row per behaviourally distinct region.
- Asymmetric inputs so a swapped-argument bug cannot hide.
