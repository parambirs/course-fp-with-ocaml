type _ hlist =
  | HNil : unit hlist
  | HCons : 'a * 'rest hlist -> ('a * 'rest) hlist

let hl : (int * (string * (bool * unit))) hlist =
  HCons (42, HCons ("hi", HCons (true, HNil)))

(* 
Write `length_hlist : type ix. ix hlist -> int` that returns the number of 
elements in an hlist. (Hint: walk the hlist; you do not need a witness list for 
this one.)
*)
let rec length_hlist : type ix. ix hlist -> int = function
  | HNil -> 0
  | HCons (_, r) -> 1 + length_hlist r

let _ = length_hlist hl
(*=> - : int = 3 *)

let _ = length_hlist HNil
(*=> - : int = 0 *)
