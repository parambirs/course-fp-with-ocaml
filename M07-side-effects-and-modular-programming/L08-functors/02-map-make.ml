(* 
The pattern: Map.Make
---------------------

The standard library's `Map` module is internally structured around a functor
called `Make`. Here is the everyday use:
*)
module Int_map = Map.Make (struct
  type t = int

  let compare = Int.compare
end)
(*=> 
module Int_map :
  sig
    type key = int
    type +!'a t
    val empty : 'a t
    val add : key -> 'a -> 'a t -> 'a t
    val add_to_list : key -> 'a -> 'a list t -> 'a list t
    ...
    val to_seq_from : key -> 'a t -> (key * 'a) Seq.t
    val add_seq : (key * 'a) Seq.t -> 'a t -> 'a t
    val of_seq : (key * 'a) Seq.t -> 'a t
  end *)

let m = 
  Int_map.empty |> Int_map.add 1 "one"
  |> Int_map.add 2 "two"
  |> Int_map.add 3 "three"
(*=> val m : string Int_map.t = <abstr> *)

let _ = Int_map.find 2 m
(*=> - : string = "two" *)

let _ = Int_map.find_opt 999 m
(*=> - : string option = None *)

(* 
`Map.Make` is the functor. Its _argument_ is the inline module `struct type t = 
int; let compare = Int.compare end`. The argument module provides the key type
and a comparison function on that type. 

`Map.Make` returns a full map module specialised to that other key type: `empty`,
`add`, `find`, `find_opt`, `mem`, and all other standard map operations. Values
can be any type. We bind the result to the name `Int_map`.

The values of the map are still polymorphic. `Int_map.t` is parameterised: an
`int -> string` map and an `int -> bool` map are different types, but both come
from the same `Int_map module`. The _key_ type is fixed by the functor application;
the _value_ type is parametric.
*)
