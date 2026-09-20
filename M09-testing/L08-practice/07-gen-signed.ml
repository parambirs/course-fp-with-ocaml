(* 
Part 3: generators and a model
*)

(* 
Problem 7: a generator that reaches the corners

A property is only as good as the inputs it sees. Write a generator 
`gen_signed : int QCheck.Gen.t` that produces a healthy mix of negative, zero, 
and positive integers, with zero appearing often enough to matter (a plain `int` 
generator almost never returns exactly `0`). The checker draws 300 samples and 
insists all three kinds show up.

Replace the placeholder with a generator that visits all three corners. 
(`QCheck.Gen.oneof_weighted` and `QCheck.Gen.return` are useful here.)
*)
let gen_signed : int QCheck.Gen.t =
  QCheck.Gen.(
    oneof_weighted
      [
        (8, QCheck.Gen.int);
        (2, return 0)
      ])

(* reference solution *)
let gen_signed : int QCheck.Gen.t =
  QCheck.Gen.oneof_weighted [
    (1, QCheck.Gen.return 0);
    (3, QCheck.Gen.int_range (-1000) (-1));
    (3, QCheck.Gen.int_range 1 1000);
  ]
