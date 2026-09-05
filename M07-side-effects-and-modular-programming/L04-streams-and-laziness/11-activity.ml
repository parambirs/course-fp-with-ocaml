(* 
Write `take_while : ('a -> bool) -> 'a stream -> 'a list` that returns the 
longest prefix of `s` whose elements satisfy `p`. The result is a _list_, not a 
stream: it terminates as soon as p returns `false`. Verify with 
`take_while (fun x -> x < 5) (from 0) = [0; 1; 2; 3; 4]`.
*)
type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, t)) = t ()
let rec from n = Cons (n, fun () -> from (n + 1))

let rec take_while p s = 
  if p (hd s) then (hd s) :: take_while p (tl s)
  else []
(*=> val take_while : ('a -> bool) -> 'a stream -> 'a list = <fun> *)

let _ = take_while (fun x -> x < 5) (from 0)
(*=> - : int list = [0; 1; 2; 3; 4] *)

let _ = take_while (fun x -> x < 0) (from 10)
(*=> - : int list = [] *)
