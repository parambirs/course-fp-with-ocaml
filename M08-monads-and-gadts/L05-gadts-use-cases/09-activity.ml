(* 
`show` _consumes_ a value given its witness. Go the other way: reusing the 
lecture's `ty`, write `default : type a. a ty -> a` that _produces_ a default 
value for the witnessed type: `0` for `T_int`, `""` for `T_string`, `false` for 
`T_bool`, a pair of defaults for `T_pair`, and `[]` for `T_list`.
*)
type _ ty =
  | T_int : int ty
  | T_string : string ty
  | T_bool : bool ty
  | T_pair : 'a ty * 'b ty -> ('a * 'b) ty
  | T_list : 'a ty -> 'a list ty

let rec default: type a. a ty -> a =
  function
  | T_int -> 0
  | T_string -> ""
  | T_bool -> false
  | T_pair (a, b) -> (default a, default b)
  | T_list _ -> []

let _ = default T_int
(*=> - : int = 0 *)

let _ = default (T_pair (T_int, T_string))
(*=> - : int * string = (0, "") *)
