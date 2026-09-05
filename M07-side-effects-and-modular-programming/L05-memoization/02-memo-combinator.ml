let time_it f =
  let t0 = Sys.time () in
  let r = f () in
  let dt = (Sys.time () -. t0) *. 1000. in
  Printf.printf "  time = %.1f ms\n%!" dt;
  r
(*=> val time_it : (unit -> 'a) -> 'a = <fun> *)

let memo f =
  let cache = Hashtbl.create 16 in
  fun x ->
    match Hashtbl.find_opt cache x with
    | Some y -> y
    | None ->
        let y = f x in
        Hashtbl.add cache x y;
        y
(*=> val memo : ('a -> 'b) -> 'a -> 'b = <fun> *)

(* 
The type signature `('a -> 'b) -> ('a -> 'b)` is identical to the function's 
own type: the wrapper hides the cache and looks like a regular function from
the outside.

The cache is created *once*, inside the call to `memo`, and captured by the
returned closure. Every call to the returned function shares the same cache.

The `16` passed to `Hashtbl.create` is only an initial-size hint, not a capacity
limit. The table grows automatically as entries are added.

The cache lives behind a `ref`-like internal: `Hashtbl.add` mutates it. 
*)

let rec fib n =
  if n < 2 then 1 else fib (n - 1) + fib (n - 2)

(* 
`fib 37` does tens of millions of additions. We use it as the slow body of an
identity-like function that returns its argument after doing that work:
*)
let slow_id x =
  let _ = fib 37 in
  x
(*=> val slow_id : 'a -> 'a = <fun> *)

let _ = time_it (fun () -> slow_id 10)  (* = 10, slow *)
(*=> 
  time = 504.8 ms
- : int = 10 *)

let _ = time_it (fun () -> slow_id 10)  (* = 10, slow AGAIN *)
(*=> 
  time = 500.9 ms
- : int = 10 *)

(* 
Now, wrap it:
*)
let memo_id = memo slow_id
(*=> val memo_id : '_weak1 -> '_weak1 = <fun> *)

let _ = time_it (fun () -> memo_id 10)  (* = 10, slow: cache miss *)
(*=> 
  time = 506.9 ms
- : int = 10 *)

let _ = time_it (fun () -> memo_id 10)  (* = 10, fast: cache hit *)
(*=> 
  time = 0.0 ms
- : int = 10 *)

let _ = time_it (fun () -> memo_id 20)  (* = 20, slow: different key *)
(*=> 
  time = 505.1 ms
- : int = 20 *)

let _ = time_it (fun () -> memo_id 10)  (* = 10, fast: still cached *)
(*=> 
  time = 0.0 ms
- : int = 10 *)

(* 
Where plain memo actually pays off? Whenever an _expensive pure function is
called repeatedly with arguments that repeat_: the same lookup inside a loop,
the same sub-expression evaluated many times, the same key queried over and over.
*)

let queries = [ 10; 20; 10; 20; 10; 20; 10; 20 ]

(* without memo: 8 slow runs *)
let _ = time_it (fun () -> List.map slow_id queries)
(*=> 
  time = 3806.4 ms
- : int list = [10; 20; 10; 20; 10; 20; 10; 20] *)

(* with a fresh memo: 2 slow runs (for 10 and 20), 6 cache hits *)
let _ = time_it (fun () -> List.map (memo slow_id) queries)
(*=> 
  time = 970.6 ms
- : int list = [10; 20; 10; 20; 10; 20; 10; 20] *)

(* 
Speedup ratio = total calls / distinct arguments
*)
