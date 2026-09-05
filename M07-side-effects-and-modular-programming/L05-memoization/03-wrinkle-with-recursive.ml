let time_it f =
  let t0 = Sys.time () in
  let r = f () in
  let dt = (Sys.time () -. t0) *. 1000. in
  Printf.printf "  time = %.1f ms\n%!" dt;
  r

let memo f =
  let cache = Hashtbl.create 16 in
  fun x ->
    match Hashtbl.find_opt cache x with
    | Some y -> y
    | None ->
        let y = f x in
        Hashtbl.add cache x y;
        y

(* 
This time we want to memoize `fib` *itself*. `fib 25` is fine. `fib 35` takes
seconds. `fib 40` takes minutes. The reason: the recursion tree branches and
recomputes overlapping subproblems exponentially many times.
*)
let rec fib n =
  if n < 2 then 1 else fib (n - 1) + fib (n - 2)

let memo_fib_outer = memo fib
(*=> val memo_fib_outer : int -> int = <fun> *)

let _ = time_it (fun () -> memo_fib_outer 35) (* slow: cache empty *)
(*=> 
  time = 210.9 ms
- : int = 14930352 *)

let _ = time_it (fun () -> memo_fib_outer 35) (* fast: outer hit *)
(*=> 
  time = 0.0 ms
- : int = 14930352 *)

let _ = time_it (fun () -> memo_fib_outer 34) (* slow: not cached *)
(*=> 
  time = 142.4 ms
- : int = 9227465 *)

(* 
Only the _outer_ call to `memo_fib_outer 35` is cached. The internal recursive
calls go back to the original `fib`, not the memoized version. The problem:
`fib`'s body says `fib (n-1) + fib (n-2)`; the names `fib` inside the body are
bound at definition time, to the non-memoized version.

To fix this we have to write `fib` so that the recursive call is *abstracted
out*: instead of calling itself by name, it calls a function we pass in. This
is called *open recursion*.
*)

