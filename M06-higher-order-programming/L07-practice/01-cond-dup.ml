(* 
Part 1: list recursion and basics
*)

(* 
Problem 1: `cond_dup`

Write a function

    cond_dup : 'a list -> ('a -> bool) -> 'a list

that takes a list and a predicate, duplicating every element that satisfies the 
predicate and leaving the rest unchanged. For example,

    cond_dup [3; 4; 5] (fun x -> x mod 2 = 1) = [3; 3; 4; 5; 5]
*)
let rec cond_dup l f =
  match l with
  | [] -> []
  | x :: rest -> 
      if f x then x :: x :: cond_dup rest f
      else x :: cond_dup rest f
(*=> val cond_dup : 'a list -> ('a -> bool) -> 'a list = <fun> *)
