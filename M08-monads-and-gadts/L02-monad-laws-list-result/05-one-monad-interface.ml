(* 
`option`, `list`, and `result` all expose the same two operations over their
own type. We can write that shared interface down as a module type:
*)
module type MONAD = sig
  type 'a t   (* e.g. 'a option, 'a list, etc. *)

  val return : 'a -> 'a t
  val bind : 'a t -> ('a -> 'b t) -> 'b t
end

(* 
Each monad we built _ascribes_ to `MONAD`, using a _sharing constraint_ 
`with type 'a t = ...` to keep its concrete carrier visible. Without it, `'a t`
stays abstract, and you could not even pass a plain `int list` to 
`List_monad.bind`. With the sharing constraint, a plain `int list` still counts
as `List_monad.t`.
*)
module Option_monad : MONAD with type 'a t = 'a option =
struct
  type 'a t = 'a option

  let return x = Some x
  let bind o f = match o with None -> None | Some x -> f x
end

module List_monad : MONAD with type 'a t = 'a list =
struct
  type 'a t = 'a list

  let return x = [ x ]
  let bind xs f = List.concat_map f xs
end

module Result_monad : MONAD with type 'a t = ('a, string) result =
struct
  type 'a t = ('a , string) result

  let return x = Ok x
  let bind r f = match r with Ok x -> f x | Error e -> Error e
end

(* 
`result` settles on `string` for its error so that `'a t` takes a single
parameter, like every other monad here. To use different types, you can turn
Result_monad into a functor that takes the error type (variants) as an arguemnt.
*)
