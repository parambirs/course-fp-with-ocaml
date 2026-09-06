(* 
Here is a toy `Set` functor, building on the `ORDERED` signature we wrote in L07.
*)
module type ORDERED = sig
  type t

  val compare : t -> t -> int
end

module SetLite (E : ORDERED) = struct
  type elt = E.t  (* From parameter `E` *)
  type t = elt list   (* ascending, no duplicates *)

  let empty = []

  let rec mem x = function
    | [] -> false
    | y :: rest ->
        let c = E.compare x y in  (* From parameter `E` *)
        c = 0 || (c > 0 && mem x rest)

  let rec add x = function
    | [] -> [ x ]
    | y :: rest as ys -> 
        let c = E.compare x y in
        if c = 0 then ys
        else if c < 0 then x :: ys
        else y :: add x rest
end

module String_set = SetLite (String)
(*=> 
module String_set :
  sig
    type elt = String.t
    type t = elt list
    val empty : 'a list
    val mem : String.t -> String.t list -> bool
    val add : String.t -> String.t list -> String.t list
  end *)

let s =
  String_set.empty
  |> String_set.add "alice"
  |> String_set.add "carol"
  |> String_set.add "alice"
(*=> val s : String.t list = ["alice"; "carol"] *)

let _ = String_set.mem "alice" s
(*=> - : bool = true *)

let _ = String_set.mem "bob" s
(*=> - : bool = false *)
