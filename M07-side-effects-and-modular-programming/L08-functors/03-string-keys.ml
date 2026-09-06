(* 
Strings as keys
---------------------

The standard `String` module already provides what `Map.Make` needs: a type `t`
(which happens to be `string`) and a `String.compare` function. So we can pass
it directly:
*)
module String_map = Map.Make (String)
(*=>
module String_map :
  sig
    type key = String.t
    type 'a t = 'a Map.Make(String).t
    val empty : 'a t
    val add : key -> 'a -> 'a t -> 'a t
    val add_to_list : key -> 'a -> 'a list t -> 'a list t
    ...
    val to_seq_from : key -> 'a t -> (key * 'a) Seq.t
    val add_seq : (key * 'a) Seq.t -> 'a t -> 'a t
    val of_seq : (key * 'a) Seq.t -> 'a t
  end  *)

let m = 
  String_map.empty 
  |> String_map.add "alice" 30
  |> String_map.add "bob" 25
  |> String_map.add "carol" 28
(*=> val m : int String_map.t = <abstr> *)

let _ = String_map.find_opt "alice" m
(*=> - : int option = Some 30 *)

let _ = String_map.find_opt "dave" m
(*=> - : int option = None *)

(* 
`String` has the right shape because the standard library is designed for it.
The standard `Int`, `Char`, and `Bytes` modules all satisfy the same interface;
you can use them as arguments to `Map.Make` directly.
*)
