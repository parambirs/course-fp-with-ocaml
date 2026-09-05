(* 
A module can hold _types_, _exceptions_, and _sub-modules_ along with _values_.
*)
module Color = struct
  type t = Red | Green | Blue

  let to_string = function
  | Red -> "red"
  | Green -> "green"
  | Blue -> "blue"
end
(*=> 
module Color :
  sig type t = Red | Green | Blue val to_string : t -> string end *)

let c : Color.t = Color.Red
(*=> val c : Color.t = Color.Red *)

let _ = Color.to_string c
(*=> - : string = "red" *)

(* 
There is a strong convention in OCaml for modules that are _about_ one principal
type: name that type `t`. So `Color.t`, not `Color.color`; `Set.t`, not `Set.set`;
`Map.t`, not `Map.map`.

The thinking is that the module name already says what kind of thing it is, and 
the type name does not need to repeat it.
*)
