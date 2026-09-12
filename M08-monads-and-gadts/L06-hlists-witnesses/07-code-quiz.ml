(* 
Write `sum_int_hlist : (int * (int * unit)) hlist -> int` that sums a two-element 
hlist of ints. (No witnesses needed: the type already promises both elements are 
int.)
*)
type _ hlist =
  | HNil : unit hlist
  | HCons : 'a * 'rest hlist -> ('a * 'rest) hlist

let sum_int_hlist (l : (int * (int * unit)) hlist) : int =
  match l with
  | HCons (x, HCons (y, HNil)) -> x + y

let hl : (int * (string * (bool * unit))) hlist =
  HCons (42, HCons ("hi", HCons (true, HNil)))

(* reference solution *)
let sum_int_hlist (HCons (x, HCons (y, HNil))) = x + y
