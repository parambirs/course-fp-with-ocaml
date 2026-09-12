type z = Z            (* zero *)
type 'n s = S of 'n   (* successor, n+1 *)

(* 
Type-level arithmetic.

Operations which _change_ a vector's length, an O(n) reverse, or appending two
vectors, need the type system to _add_ lengths. We cannot write `'m + 'n`, but
we can encode addition as a relation witnessed by a value: a `('m, 'n, 'o) plus`
is a _proof_ that `'m + 'n = 'o`.
*)
type (_, _, _) plus =
  | PlusZero : (z, 'n, 'n) plus (* 0 + n = n *)
  | PlusSucc : ('m, 'n, 'o) plus -> ('m s, 'n, 'o s) plus (* m+n=o, so (m+1)+n = o+1 *)

(* 
A value of this type _is_ a proof; this is the Curry-Howard correspondence
(propositions are types, proofs are values). `PlusZero` is the base fact
`0 + n = n`; `PlusSucc` adds one to the first summand and to the sum. With it,
`append` can promise that the result length is exactly the sum of the inputs.

Its type says so:

    val append:
      ('m, 'n, 'o) plus -> ('a, 'm) vec -> ('a, 'n) vec -> ('a, 'o) vec
*)

(* 
The technique scales to other arithmetic. _Multiplication_ `('m, 'n, 'o) mult`
meaning `m * n = o`, is built from `plus`, because `(m+1) * n = n + m*n`:
*)
type (_, _, _) mult =
  | MultZero : (z, 'n, z) mult (* 0 * n = 0 *)
  | MultSucc :
      ('n, 'p, 'o) plus * ('m, 'n, 'p) mult
      -> ('m s, 'n, 'o) mult
      (* m*n=p and n+p=o, so (m+1)*n = o *)

(* 
And _minimum_ `('m, 'n, 'o) min` meaning `min m n = o`, has three cases
*)
type (_, _, _) min =
  | MinZero1 : (z, 'n, z) min   (* min 0 n = 0 *)
  | MinZero2 : ('m, z, z) min   (* min m 0 = 0 *)
  | MinSucc : ('m, 'n, 'o) min -> ('m s, 'n s, 'o s) min

(* 
The price is the same throughout: _you_ supply the proof by hand. Appending a
2-vector to a 3-vector needs the value `PlusSucc (Plus Succ PlusZero)`, a proof
that `2 + 3 = 5`, passed in explicitly.

Languages built for this (Agda, Idris, F* ) construct such proofs automatically;
in OCaml it is manual.
*)
