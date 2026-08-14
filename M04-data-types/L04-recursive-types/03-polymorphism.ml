(* 
A definition that contains type variables is *polymorphic*. The word decomposes:
*poly* = many, *morph* = shape. 

- `'a lst` is a polymorphic data type. One declaration, many instantiations: 
	`int lst`, `string lst`, `shape lst`, ...
- In `'a lst`, the `lst` part if called a *type constructor*: it takes a type
	(like `int`) and constructs a type (`int lst`)
- This is the same idea as Java generics and C++ template instantiation, where
	one definition is reused at many element types.
*)

(* 
Polymorphic *function* example: the identity function
*)
let id x = x
(*=> val id : 'a -> 'a = <fun> *)

(* 
One definition works for every choice of `'a`.
*)
