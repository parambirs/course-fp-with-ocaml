(* 
When the count isn't known: `while`

`for` is the right loop when you know the count of iterations in advance. 
`while` is the loop you reach for when the iteration stops on a _runtime 
condition_: the index where a search succeeds, the iteration where a fixpoint 
is reached, the point in an input stream where the structure changes.

Example: linear search
*)
let find_index p a =
  let n = Array.length a in
  let i = ref 0 in
  while !i < n && not (p a.(!i)) do
    incr i
  done;
  if !i < n then Some !i else None
(*=> val find_index : ('a -> bool) -> 'a array -> int option = <fun> *)

let _ = find_index (fun x -> x < 0) [| 1; 3; -5; 7 |]
(*=> - : int option = Some 2 *)

let _ = find_index (fun x -> x < 0) [| 1; 3; 5; 7 |]
(*=> - : int option = None *)

(* 
The loop variable `i` is a `ref`, because the body needs to mutate it. OCaml's
`for` gives you a fresh immutable binding each iteration; `while` is where refs
and loops fit together.

The same shape works for any "until found / until stable / until out of input"
pattern.
*)

(* 
Default to immutable. Immutable data has three concrete payoffs. 

First, you do not have to think about aliasing: two names for the same value 
behave identically whether they share a heap object or not, because the heap 
object cannot change.

Second, the implementation is free to share structure cheaply: a new list 
`x :: xs` shares all of `xs` with the original, no copy needed. 

Third, immutable data is perfect fit for _concurrency_: two threads (or two
domains, or two distant cores) can read the same value at once without locks,
because there is nothing to race over. 

The recommendation, then, is the same one OCaml itself follows: use immutable
data structures by default, and reach for mutation when performance, expressivity,
or interop genuinely requires it.
*)