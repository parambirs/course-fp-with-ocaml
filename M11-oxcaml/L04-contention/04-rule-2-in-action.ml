(* 
Rule 2: everything inside a contended value is also contended

Here is a record whose only field is _immutable_, but the field holds a (mutable)
array. Reading the field from a contended `box` is fine: the field itself is
immutable. But the array you get out is still the shared array, so it comes out
`contended`, and writing through it is rejected:
*)

type box = { arr : int array }

let write_through(b : box @ contended) = b.arr.(0) <- 7
(*=> 
12 | let write_through(b : box @ contended) = b.arr.(0) <- 7
                                              ^^^^^
Error: This value is "contended"
         because it is the field "arr" of the record at file "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L04-contention/04-rule-2-in-action.ml", line 12, characters 41-42
         which is "contended".
       However, the highlighted expression is expected to be "uncontended". *)

(* 
Read the error: the _array_ is contended _because the record it came from_ is
contended. Contention is contagious downward through every component. There is
no path from a contended container to an uncontended part.

Reading an array element is also not allowed:
*)
let read_through(b : box @ contended) = b.arr.(0)
(*=> 
28 | let read_through(b : box @ contended) = b.arr.(0)
                                             ^^^^^
Error: This value is "contended"
         because it is the field "arr" of the record at file "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L04-contention/04-rule-2-in-action.ml", line 28, characters 40-41
         which is "contended".
       However, the highlighted expression is expected to be "uncontended". *)
