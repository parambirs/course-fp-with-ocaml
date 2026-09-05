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

(* closed: the body names itself *)
let rec fib n =
  if n < 2 then 1 else fib (n - 1) + fib (n - 2)

(* 
To memoize `fib`, we have to write it so that the recursive call is *abstracted
out*: instead of calling itself by name, it calls a function we pass in. This
is called *open recursion*.
*)

(* open: the body calls `self`, supplied by the caller *)
let rec fib_open self n =
  if n < 2 then 1 else self (n - 1) + self (n - 2)
(*=> val fib_open : (int -> int) -> int -> int = <fun> *)

(* 
The first argument is the "recursive call" function; the second is the input.

To recover the ordinary recursive `fib` you would pass `fib_open` a `self` equal
to `fib` itself, which is exactly what `let rec` does automatically.
*)

(* 
The trick: we get to *choose* what `self` is. If `self` is the memoized version,
every internal call hits the cache too. That choice is what plain `memo fib` 
could not make, and it is what `memo_rec` (next) will make for us.
*)
