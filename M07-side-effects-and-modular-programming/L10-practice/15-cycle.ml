(* 
Problem 15: `cycle`
-------------------

Write a function

    cycle : 'a list -> 'a stream  

that turns a non-empty list into the infinite stream that repeats it forever. 
For example, `cycle [1; 2; 3]` is the stream `1, 2, 3, 1, 2, 3, 1, ...`. On the 
empty list, raise `Invalid_argument` (there is nothing to cycle).
*)

type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, t)) = t ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let rec cycle lst = 
  match lst with
  | [] -> raise (Invalid_argument "empty list")
  | x :: rest -> Cons(x, fun () -> cycle (rest @ [x]))

(* reference solution *)
let cycle lst =
  if lst = [] then invalid_arg "cycle: empty list";
  let rec go = function
    | [] -> go lst
    | x :: xs -> Cons (x, fun () -> go xs)
  in
  go lst
  