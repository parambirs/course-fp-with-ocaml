(* 
Everything declared in a module is visible by default. This module introduces
the fix: _module signatures_. A signature is a type-level description of a 
module, listing the names that escape and the types they have. Once you constrain
a module by a signature, anything _not_ listed in the signature becomes invisible
to callers. The signature is the wall between implementer and user; only what is
in the signature crosses it.

This is OCaml's encapsulation story: same idea as `private`/`public`/`interface`,
but it lives at the _module_ level rather than at the value level. The mechanism
is structural rather than nominal, and it is checked entirely at compile time.
*)

(* 
Recall: the stack whose `ref` leaks
*)
module Stack = struct
  let s = ref []
  
  let push x = s := x :: !s

  let pop () =
    match !s with
    | [] -> None
    | x :: rest ->
        s := rest;
        Some x

  let peek () =
    match !s with
    | [] -> None
    | x :: _ -> Some x
end

(* 
Because nothing constrains the module, the internal `s` is just another name
anyone can reach. 
*)
let () = Stack.push 3
let () = Stack.push 1
let () = Stack.push 2
let _ = !Stack.s  (* = [2; 1; 3] *)

(* sort the stack's internals: meaningless for a LIFO stack *)
let () = Stack.s := List.sort compare !Stack.s
let _ = !Stack.s      (* = [1; 2; 3] *)
let _ = Stack.pop ()  (* = Some 1, not Some 2! *)

(* 
The invariant "`pop` returns elements last-in-first-out" is *unenforceable*
as long as the `ref` leaks.
*)
