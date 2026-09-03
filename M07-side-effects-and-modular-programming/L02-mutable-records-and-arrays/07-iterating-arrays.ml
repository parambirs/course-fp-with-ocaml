(* 
The `Array` module mirrors the higher-order functions we have seen on lists.

- `Array.iter` is the side-effecting walk
- `Array.map` returns a new array
- there are also `fold_left`, `fold_right`, `length`, `to_list`.
*)
let a = [| 10; 20; 30 |]
(*=> val a : int array = [|10; 20; 30|] *)

let () = Array.iter (fun x -> print_endline (string_of_int x)) a
(*=> 
10
20
30 *)

(* 
`Array.iter` returns `unit`; it is for *effect*, not for value.
*)

let b = Array.map (fun x -> print_endline (string_of_int x)) a
(*=>
10
20
30
val b : unit array = [|(); (); ()|] *)

(* 
When the callback runs for its effect, `iter` says so in its type; reserve
`map` for callbacks whose results you keep.
*)

(* 
For a pure transformation that does not mutate the input, use `Array.map`.
`Array.map` allocates a new array and leaves the input unchanged.
*)
let a = [| 10; 20; 30 |]
let b = Array.map (fun x -> x * 2) a
(*=> val b : int array = [|20; 40; 60|] *)

let _ = a
(*=> - : int array = [|10; 20; 30|] *)

(* 
To update the input in place, use `Array.iteri`, which passes the index
alongside the element, and write back through `a.(i) <-`:
*)
let a = [| 10; 20; 30 |]
let () = Array.iteri (fun i x -> a.(i) <- x * 2) a  (* updated in place *)

let _ = a
(*=> - : int array = [|20; 40; 60|] *)
