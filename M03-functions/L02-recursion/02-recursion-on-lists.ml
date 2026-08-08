(* 
Lists are the workhorse data structure of every ML-family language, and recursion
on lists is the workhorse pattern.

Here is the classic: count the elements of a list:
*)
let rec length xs =
	match xs with [] -> 0 | _ :: rest -> 1 + length rest
(*=> val length : 'a list -> int = <fun> *)

let _ = length [ 10; 20; 30; 40 ]
(*=> - : int = 4 *)

(* 
The function uses `match ... with`. Read it as a multi-way branch on the _shape_
of the input:
- `[] -> 0`: if the list is empty, return 0
- `_ :: rest -> 1 + length rest`: if the list has a head element (which we don't
	care about, denoted `_`) and a tail `rest`, return 1 plus the length of `rest`.

The `::` is the _cons_ constructor. The pattern `_ :: rest` matches any non-empty 
list and binds `rest` to the tail.

This shape (one base case for the empty list, one recursive case that strips
one element and recurs on the rest) is so common it has a name: _structural
recursion on lists_. Most list functions in OCaml's standard library are written
this way: `List.map`, `List.length`, `List.filter`, `List.fold_left` etc.
*)
