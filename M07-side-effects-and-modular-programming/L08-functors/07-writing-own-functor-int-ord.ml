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

module Int_ord : ORDERED = struct
  type t = int
  let compare = Int.compare
end
(*=> module Int_ord : ORDERED *)

module Int_set = SetLite (Int_ord)
(*=> 
module Int_set :
  sig
    type elt = Int_ord.t
    type t = elt list
    val empty : 'a list
    val mem : Int_ord.t -> Int_ord.t list -> bool
    val add : Int_ord.t -> Int_ord.t list -> Int_ord.t list
  end *)

let s =
  Int_set.empty
  (* |> Int_set.add 8 *)
(*=>
Error: The constant 8 has type int but an expression was expected of type
         Int_ord.t  *)

(* 
One caveat with the way we defined `Int_ord`: sealing it as 
`module Int_ord : ORDERED = ...` hides `t`, so the resulting set's element type
is abstract and we can not build an element to insert in the set.

The fix: Keep `t` usable with a signature _constraint_, `ORDERED with type t = int`
*)
module Int_ord : ORDERED with type t = int = struct
  type t = int
  let compare = Int.compare
end
(*=> module Int_ord : sig type t = int val compare : t -> t -> int end *)

module Int_set = SetLite (Int_ord)

let s =
  Int_set.empty
  |> Int_set.add 8
  |> Int_set.add 2
  |> Int_set.add 5
(*=> val s : Int_ord.t list = [2; 5; 8] *)
