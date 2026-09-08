(* 
Problem 18: `partial_sums`
--------------------------

Write a function

    partial_sums : int stream -> int stream

that turns a stream into its stream of running totals: the `n`th output is the 
sum of the first `n + 1` inputs. For example, the partial sums of `1, 2, 3, 4, 
...` are `1, 3, 6, 10, ...`. This is a _scan_: like a fold, but it emits every 
intermediate accumulator instead of only the final one (and on an infinite 
stream there is no final one).
*)

type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, t)) = t ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let rec from n = Cons (n, fun () -> from (n + 1))

let partial_sums s =  
  let rec next prev_sum stream = 
    let current_sum = prev_sum + hd stream in
    Cons (current_sum, fun () -> next current_sum (tl stream))
  in
  next 0 s
