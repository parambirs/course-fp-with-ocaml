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

(* 
Dynamic-programming case: edit distance
---------------------------------------

Memoization is the engine behind most of dynamic programming. The technique is
just memoized recursion.

*Edit distance* (also known as Levenshtein distance) between two strings is the
minimum number of single-character insertions, deletions, or substitutions 
needed to turn one into the other.

         ⎧ ∣t∣                                    if ∣s∣=0
d(s,t) = ⎨ ∣s∣                                    if ∣t∣=0
         ⎩ min{d(s′,t)+1, d(s,t′)+1, d(s′,t′)+c}  otherwise

where `s'` and `t'` are `s` and `t` with their last characters dropped, and 
`c` is `0` if the last characters of `s` and `t` agree (no substitution) or
`1` otherwise.

`d("kitten", "sitting") = 3`

The three-way branch is what makes the naive recursion exponential, and what
memoization collapses.
*)

(* 
A direct translation:
*)
let rec edit_dist (s, t) =
  let ls = String.length s and lt = String.length t in
  if ls = 0 then lt
  else if lt = 0 then ls
  else
    let s' = String.sub s 0 (ls - 1) in
    let t' = String.sub t 0 (lt - 1) in
    let c = if s.[ls - 1] = t.[lt - 1] then 0 else 1 in
    min
      (edit_dist (s', t) + 1)
      (min (edit_dist (s, t') + 1) (edit_dist (s', t') + c))
(*=> val edit_dist : string * string -> int = <fun> *)

let _ = edit_dist ("kitten", "sitting")
(*=> - : int = 3 *)

let _ = edit_dist ("kitten 4.08", "sitting 4.08") (* takes a looooong time! *)
(*=> - : int = 3 *)

(* 
The same fix from `fib`. Rewrite in open-recursion form, then hit with `memo_rec`:
*)
let edit_dist_open self (s, t) =
  let ls = String.length s and lt = String.length t in
  if ls = 0 then lt
  else if lt = 0 then ls
  else
    let s' = String.sub s 0 (ls - 1) in
    let t' = String.sub t 0 (lt - 1) in
    let c = if s.[ls - 1] = t.[lt - 1] then 0 else 1 in
    min
      (self (s', t) + 1)
      (min (self (s, t') + 1) (self (s', t') + c))
(*=> val edit_dist_open : (string * string -> int) -> string * string -> int =
  <fun> *)

let edit_dist_memo = memo_rec edit_dist_open
(*=> val edit_dist_memo : string * string -> int = <fun> *)

let _ = time_it (fun () -> edit_dist_memo ("kitten", "sitting"))
(*=> 
  time = 0.1 ms
- : int = 3 *)

let _ = time_it (fun () -> edit_dist_memo ("kitten 4.08", "sitting 4.08"))
(*=> 
  time = 0.2 ms
- : int = 3 *)

(* 
Both runs now finish quickly. The memoized version computes each `(s', t')` pair
at most once; the total work is proportional to the number of distinct sub-pairs,
which is O(|s| * |t|).

This is *exactly* the dynamic-programming table you may have seen filled in row
by row in an algorithms class. The recursive formulation plus memoization gives
the same complexity without the bookkeeping.
*)
