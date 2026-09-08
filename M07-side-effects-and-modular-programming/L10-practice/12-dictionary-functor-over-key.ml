(* 
Problem 12: a dictionary functor over a key
-------------------------------------------

A companion to the set: a small `Map.Make`-style dictionary, parameterised by a 
key module that knows how to test keys for equality. Given

    module type KEY = sig
      type t
      val equal : t -> t -> bool
    end

implement

    module MakeDict : functor (K : KEY) -> DICT with type key = K.t

for

    module type DICT = sig
      type key
      type 'v t
      val empty  : 'v t
      val add    : key -> 'v -> 'v t -> 'v t
      val find   : key -> 'v t -> 'v option
      val remove : key -> 'v t -> 'v t
    end

`add k v d` returns a dictionary mapping `k` to `v` and agreeing with `d` 
elsewhere (a later `add` on the same key wins). `find` returns `Some v` or 
`None`; `remove` drops a key. Note the value type `'v` stays polymorphic: only 
the key type is fixed by the functor.
*)

module type KEY = sig
  type t

  val equal : t -> t -> bool
end

module type DICT = sig
  type key
  type 'v t

  val empty : 'v t
  val add : key -> 'v -> 'v t -> 'v t
  val find : key -> 'v t -> 'v option
  val remove : key -> 'v t -> 'v t
end

module MakeDict (K : KEY) : DICT with type key = K.t =
struct
  (* Implement the dictionary here. *)
  type key = K.t
  type 'v t = (key * 'v) list

  let empty = []
  
  let rec add k v d = 
    match d with
    | [] -> [(k, v)]
    | (k', v') :: rest ->
        if K.equal k k' then (k, v) :: rest
        else (k', v') :: add k v rest
  
  let rec find k d = 
    match d with
    | [] -> None
    | (k', v) :: rest ->
        if K.equal k k' then Some v
        else find k rest

  let rec remove k d = 
    match d with
    | [] -> []
    | (k', v) :: rest ->
        if K.equal k k' then rest
        else (k', v) :: remove k rest
end

(* reference solution *)
module MakeDict (K : KEY) : DICT with type key = K.t =
struct
  (* Implement the dictionary here. *)
  type key = K.t
  type 'v t = (key * 'v) list

  let empty = []
  
  let rec remove k d = 
    List.filter (fun (k', _) -> not (K.equal k k')) d

  let rec add k v d = 
    (k, v) :: remove k d    
  
  let rec find k = function
    | [] -> None
    | (k', v) :: rest ->
        if K.equal k k' then Some v
        else find k rest
end

(* 
The value type `'v` is a parameter on `t`, so one `MakeDict(StrKey)` serves
string-keyed dictionaries of _any_ value type. (`Map.Make` does the same with a
balanced tree instead of a list, for O(log n) operations).
*)
