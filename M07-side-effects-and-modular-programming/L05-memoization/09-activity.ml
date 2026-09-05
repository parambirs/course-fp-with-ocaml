(* 
Use `memo_rec` to build a fast binomial-coefficient function.

1. Write `binom_open self (n, k)` in open-recursion form, using the identity 
   `C(n, k) = C(n-1, k-1) + C(n-1, k)` with base cases `C(n, 0) = 1` and 
   `C(n, n) = 1`.
2. Define `binom_memo = memo_rec binom_open`.
3. Check that `binom_memo (30, 15) = 155117520` returns instantly (the naive 
   recursion would explore O(2^n) calls).

Keep the argument as a tuple `(n, k)` so the hashtable can key on the pair.
*)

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

let binom_open self (n, k) = 
  match (n, k) with
  | (_, 0) -> 1
  | (n, k) when n = k -> 1
  | (n, k) ->
      self (n - 1, k - 1) + self (n - 1, k)
(*=> val binom_open : (int * int -> int) -> int * int -> int = <fun> *)

let binom_memo = memo_rec binom_open
(*=> val binom_memo : int * int -> int = <fun> *)

let _ = binom_memo (30, 15)
(*=> - : int = 155117520 *)

(* reference solution *)
let binom_open self (n, k) = 
  if k = 0 || k = n then 1
  else self (n - 1, k - 1) + self (n - 1, k)
  