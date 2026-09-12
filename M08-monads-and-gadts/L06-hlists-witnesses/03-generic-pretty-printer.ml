type _ hlist =
  | HNil : unit hlist
  | HCons : 'a * 'rest hlist -> ('a * 'rest) hlist

type _ ty =
  | T_int : int ty
  | T_string : string ty
  | T_bool : bool ty

type _ tylist =
  (* one witness per element *)
  | TyNil : unit tylist
  | TyCons : 'a ty * 'rest tylist -> ('a * 'rest) tylist

let hl : (int * (string * (bool * unit))) hlist =
  HCons (42, HCons ("hi", HCons (true, HNil)))

let tys : (int * (string * (bool * unit))) tylist =
  TyCons (T_int, TyCons (T_string, TyCons (T_bool, TyNil)))

(* 
One recursive function walks both structures in lock-step, using each witness
to render its element.
*)
let pp_one : type a. a ty -> a -> string =
  fun t v ->
    match t with
    | T_int -> string_of_int v
    | T_string -> "\"" ^ v ^ "\""
    | T_bool -> string_of_bool v

let rec pp_hlist : type ix.
    ix tylist -> ix hlist -> string list =
  fun tys hl ->
    match (tys, hl) with
    | TyNil, HNil -> []
    | TyCons (t, trest), HCons (v, vrest) ->
        pp_one t v :: pp_hlist trest vrest
(* 
the shared index `ix` forces witness and hlist to align.
*)

let _ = pp_hlist tys hl
(*=> - : string list = ["42"; "\"hi\""; "true"] *)

(* 
We could write `fold_hlist` of the same shape, or `map_hlist`, or whatever
pattern fits the problem.

The compiler refines `ix` (the shared index) at each `TyCons / HCons` step. In
the body, `t : 'a ty` and `v : 'a` for the same `'a` at this position. The
compiler keeps the witness and the value aligned every step of the recursion.
*)

(* 
Mismatching witness and value: compile error
*)
let tys' : (int * (string * unit)) tylist =
  TyCons (T_int, TyCons (T_string, TyNil))

let hl' : (string * (int * unit)) hlist =
  HCons ("oops", HCons (5, HNil))

let _ = pp_hlist tys' hl'
(*=> 
Error: The value hl' has type (string * (int * unit)) hlist
       but an expression was expected of type (int * (string * unit)) hlist
       Type string is not compatible with type int *)

(* 
This is the design strength of GADTs: a single shared type parameter across two
structures pins down a constraint that would otherwise be a runtime "I hope the
types match" assertion.
*)
