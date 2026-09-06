(* 
A common pattern: you want a `Map`-like module that has _all_ the operations of
a standard `Map`, _plus_ a few of your own. The `include` keyword combines with
functor application to make this easy.
*)
module Int_map = struct
  include Map.Make (Int)

  let pp pp_value fmt m =
    iter
      (fun k v ->
        Format.fprintf fmt "%d -> %a; " k pp_value v)
      m
end

(* 
This pattern is _the_ way to extend a standard library data structure with 
project-specific helpers. You see it constantly in real OCaml codebases.
*)
