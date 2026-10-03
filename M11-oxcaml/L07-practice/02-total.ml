(* 
Problem 2: `total`

Whole data structures can be local too. Complete

    total : int list @ local -> int

which sums a local list of integers. The list (its cons cells and all) is local, 
but the `int` sum mode-crosses out.

Implement `total` by recursion on the local list.
*)
let rec total (xs : int list @ local) : int =
  match xs with
  | [] -> 0
  | x :: rest -> x + total rest
