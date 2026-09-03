(* 
You rarely write a large array as a literal. The standard library gives you
three constructors.
*)
let _ = Array.make 5 0
(*=> - : int array = [|0; 0; 0; 0; 0|] *)

let _ = Array.init 5 (fun i -> i * i)
(*=> - : int array = [|0; 1; 4; 9; 16|] *)

let _ = Array.of_list [ 10; 20; 30 ]
(*=> - : int array = [|10; 20; 30|] *)

(* 
`Array.make n x` creates an array of length `n` with every element `x`.

`Array.init n f` creates an array of length `n` where element `i` is `f i`.

`Array.of_list xs` converts an existing list `xs` into an array.
*)

(* 
`Array.init` is the one to remember.
*)
