(* 
We can replace the `(unit -> 'a stream)` thunk in the stream with 
`'a stream Lazy.t`. Each tail is now memoized: forced once, cached, and reused.
*)
type 'a lstream = LCons of 'a * 'a lstream Lazy.t

let lhd (LCons (x, _)) = x
(*=> val lhd : 'a lstream -> 'a = <fun> *)

let ltl (LCons (_, t)) = Lazy.force t
(*=> val ltl : 'a lstream -> 'a lstream = <fun> *)

let rec ltake n s =
  if n = 0 then [] else (lhd s) :: ltake (n - 1) (ltl s)
(*=> val ltake : int -> 'a lstream -> 'a list = <fun> *)

let rec lzip f s1 s2 =
  LCons (f (lhd s1) (lhd s2), lazy (lzip f (ltl s1) (ltl s2)))
(*=> val lzip : ('a -> 'b -> 'c) -> 'a lstream -> 'b lstream -> 'c lstream = <fun> *)

let rec lfrom n = LCons (n, lazy (lfrom (n + 1)))
(*=> val lfrom : int -> int lstream = <fun> *)

let _ = ltake 5 (lfrom 0)
(*=> - : int list = [0; 1; 2; 3; 4] *)
