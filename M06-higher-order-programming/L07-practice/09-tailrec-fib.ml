(* 
The textbook recursive Fibonacci

    let rec fib n =
      if n = 0 then 0
      else if n = 1 then 1
      else fib (n - 1) + fib (n - 2)

has exponential running time: computing `fib 46` this way is already unbearable. 
But Fibonacci can be computed in linear time by carrying the current and previous 
values as you go. Implement

    fib_tailrec : int -> int

as a _tail-recursive_ function (each recursive call is in tail position) so that 
`fib_tailrec 46 = 1836311903` returns instantly. (Why stop at 46? The in-browser 
toplevel compiles to JavaScript, where OCaml ints are 32-bit; `fib 47` already 
overflows them. On native 64-bit OCaml you could go much further.)
*)
let fib_tailrec n =
  let rec go m p1 p2 =
    if m = n then p2
    else go (m + 1) p2 (p1 + p2)
  in
  if n < 2 then n
  else go 2 1 1 
(*=> val fib_tailrec : int -> int = <fun> *)

let _ = fib_tailrec 46
(*=> - : int = 1836311903 *)
