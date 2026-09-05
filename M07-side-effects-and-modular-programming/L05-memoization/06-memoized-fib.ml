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

let memo_rec f_open =
  let dummy _ = assert false in (* never actually called *)
  let self_ref = ref dummy in
  let f_memo = memo (fun x -> f_open !self_ref x) in
  self_ref := f_memo;
  f_memo

let rec fib_open self n =
  if n < 2 then 1 else self (n - 1) + self (n - 2)

(* 
The payoff:
*)
let fib_memo = memo_rec fib_open
(*=> val fib_memo : int -> int = <fun> *)

let _ = time_it (fun () -> fib_memo 31)
(*=> 
  time = 0.0 ms
- : int = 2178309 *)

let _ = time_it (fun () -> fib_memo 31)
(*=> 
  time = 0.0 ms
- : int = 2178309 *)

let _ = time_it (fun () -> fib_memo 35)
(*=> 
  time = 0.0 ms
- : int = 14930352 *)

# let _ = time_it (fun () -> fib_memo 89);;
(*=> 
  time = 0.0 ms
- : int = 2880067194370816120 *)
