type _ hlist =
  | HNil : unit hlist
  | HCons : 'a * 'rest hlist -> ('a * 'rest) hlist

let hl : (int * (string * (bool * unit))) hlist =
  HCons (42, HCons ("hi", HCons (true, HNil)))

(* 
To _print_ an element we need to know its type at runtime, and that is exactly
the witness `ty` from the previous lecture's pretty-printer. The one new idea:
pair a whole _list_ of those witnesses with the hlist, indexed by the **same**
type, so each witness sits opposite the element it describes.
*)

(* 
A witness list matching the hlist
*)
type _ ty =
  | T_int : int ty
  | T_string : string ty
  | T_bool : bool ty

type _ tylist =
  (* one witness per element *)
  | TyNil : unit tylist
  | TyCons : 'a ty * 'rest tylist -> ('a * 'rest) tylist

let tys : (int * (string * (bool * unit))) tylist =
  TyCons (T_int, TyCons (T_string, TyCons (T_bool, TyNil)))

(* 
`tylist` mirrors `hlist`: the same `unit / 'a * 'rest` index. Witness list and
hlist share one index, so a witness lines up with each element and any mismatch
is rejected.

That shared index is the whole trick: an `hlist` of shape `(int * (string * 
(bool * unit)))` demands a `tylist` of the same shape, so the two recurse
together with a witness always opposite its value.
*)
