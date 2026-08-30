(* 
Write a function

    n_times : ('a -> 'a) * int * 'a -> 'a

such that `n_times (f, n, v)` applies `f` to `v` exactly `n` times. For example, 
`n_times ((fun x -> x + 1), 50, 0) = 50`. If `n <= 0` return `v` unchanged.
*)
let rec n_times (f, n, v) =
  if n <= 0 then v
  else n_times (f, n - 1, f v)
(*=> val n_times : ('a -> 'a) * int * 'a -> 'a = <fun> *)
