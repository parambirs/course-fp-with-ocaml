(* 
Writing your own functor
------------------------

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
(*=> 
module SetLite :
  (E : ORDERED) ->
    sig
      type elt = E.t
      type t = elt list
      val empty : 'a list
      val mem : E.t -> E.t list -> bool
      val add : E.t -> E.t list -> E.t list
    end *)

module Int_set = SetLite (struct
  type t = int

  let compare = Int.compare
end)
(*=> 
module Int_set :
  sig
    type elt = int
    type t = elt list
    val empty : 'a list
    val mem : int -> int list -> bool
    val add : int -> int list -> int list
  end *)

let s =
  Int_set.empty
  |> Int_set.add 8
  |> Int_set.add 2
  |> Int_set.add 5
(*=> val s : int list = [2; 5; 8] *)

let _ = Int_set.mem 5 s
(*=> - : bool = true *)

let _ = Int_set.mem 99 s
(*=> - : bool = false *)
