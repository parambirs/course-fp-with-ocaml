(* 
Proving zero allocation
-----------------------

Locality controls _where_ a value lives; it says nothing about whether the value
is _boxed_. Those are separate axes, and the cleanest way to see the difference
is to ask the compiler to prove a function allocates nothing on the heap.

OxCaml has an annotation for that, `[@zero_alloc]`, checked by the native `-O3`
compiler: compilation fails unless the function provably never touches the heap.
*)
type point = { x : float; y : float }

let[@zero_alloc] distance (a @ local) (b @ local) : float =
  let dx = a.x -. b.x in
  let dy = a.y -. b.y in
  Float.sqrt (dx *. dx +. dy *. dy)

(*=>
> ocamlopt 11-proving-zero-allocation.ml
File "11-proving-zero-allocation.ml", line 1:
Warning 24 [bad-module-name]: bad source file name: "11-proving-zero-allocation" is not a valid module name.

File "11-proving-zero-allocation.ml", line 14, characters 5-15:
14 | let[@zero_alloc] distance (a @ local) (b @ local) : float =
          ^^^^^^^^^^
Error: Annotation check for zero_alloc failed on function 11-proving-zero-allocation.distance (caml11-proving-zero-allocation__distance_0_1_code).

File "11-proving-zero-allocation.ml", line 17, characters 2-35:
17 |   Float.sqrt (dx *. dx +. dy *. dy)
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: allocation of 16 bytes for float*)

(* 
The points are on the stack, but the _result_ is a bare `float`, and a boxed
`float` is a 16-byte heap block.
*)
