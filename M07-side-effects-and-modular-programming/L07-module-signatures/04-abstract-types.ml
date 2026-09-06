(* 
A signature can hide the *type* of a module's representation.

Why would you want that? A stack might be implemented today as a list and
tomorrow as a mutable array. If callers know the shape, they can pattern-match 
on it directly, or build values of it without going through the module's 
constructors, and then any later change to the representation silently breaks 
them.

Hiding the type, not just the values, is what gives you the freedom to change
the implementation later without consulting every caller.
*)

module type STACK = sig
  type 'a t

  val empty : 'a t
  val push : 'a -> 'a t -> 'a t
  val pop : 'a t -> ('a * 'a t) option
end

module Stack : STACK = struct
  type 'a t = 'a list

  let empty = []
  let push x s = x :: s

  let pop = function
    | [] -> None
    | x :: rest -> Some (x, rest)
end
(*=> module Stack : STACK *)

let s = Stack.push 1 (Stack.push 2 (Stack.push 3 Stack.empty))
(*=> val s : int Stack.t = <abstr> *)

let _ = Stack.pop s
(*=> - : (int * int Stack.t) option = Some (1, <abstr>) *)

(* 
`type 'a t` declares that the module has a parameterised type called `t`, but
does _not_ say what `t` is. From outside, `Stack.t` is an _abstract type_: a 
token you can pass around but cannot look inside.

The implementation knows that `'a t` is `'a list`, and inside the module you can
write `[]` and `::` directly. Outside, code only sees the abstract `Stack.t`;
the only way to _make_ a stack is to start from `Stack.empty` and apply 
`Stack.push`. The only way to _take apart_ a stack is through `Stack.pop`. 

If you later switch the representation to a `Dynarray`, or to a record that 
catches the current depth, no external code notices. The signature is the _only_
place the rest of the program sees the type.

Abstract types are how almost every serious OCaml library is structured. `Set.t`,
`Map.t`, `Hashtbl.t`, `Buffer.t`: all abstract, manipulated only through the
module's operations.
*)
