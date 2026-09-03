(* 
An _array_ is a fixed-size, mutable sequence of values, all of the same type.
The literal syntax uses bar-brackets.
*)
let a = [| 10; 20; 30; 40; 50 |]
(*=> val a : int array = [|10; 20; 30; 40; 50|] *)

let _ = a.(0)
(*=> - : int = 10 *)

let _ = a.(2)
(*=> - : int = 30 *)

let () = a.(2) <- 999

let _ = a
(*=> - : int array = [|10; 20; 999; 40; 50|] *)

(* 
- Indexing is `a.(i)`
- Indexing is zero-based
- Assignment is `a.(i) <- value`, the same `<-` operator we saw on records
- Out-of-bounds access raises the standard exception `Invalid_argument`
*)

(* 
Why `a.(i)` instead of `a[i]` like C, Java, or Python? Square brackets are already
taken by list syntax (`[1; 2; 3]`), and the language designers wanted indexing
to look syntactically distinct from list construction.
*)

(* 
The compiler treats `a.(i)` and `a.(i) <- v` as primitive operations: there is
no function call overhead and they compile to direct array loads and stores.
*)
