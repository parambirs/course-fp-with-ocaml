(* 
The witness GADT below covers three types: `String_t`, `Int_t`, and `Bool_t`. 
Implement `convert3 : type a. a t -> a -> string` over all three witnesses: 
strings rendered in quotes, ints with `string_of_int`, bools with `string_of_bool`.
*)
type _ t =
  | String_t : string t
  | Int_t : int t
  | Bool_t : bool t

let convert3 : type a. a t -> a -> string =
 fun t v ->
  match t with
  | String_t -> "\"" ^ v ^ "\""
  | Int_t -> string_of_int v
  | Bool_t -> string_of_bool v
  
