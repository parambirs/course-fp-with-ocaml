(* 
A pure closure is portable. A pure function captures nothing the rules can 
object to:
*)
let test_portable () =
  let (f @ portable) = fun x y -> x + y in
  f 1 2

let () = Printf.printf "test_portable () = %d\n" (test_portable ())
(*=> test_portable () = 3 *)

(* 
Capturing a `ref` and _mutating_ it is what falls afoul. In the following 
example, the mutation of the captured ref is rejected:
*)
let test_nonportable () =
  let r = ref 0 in
  let (counter @ portable) () = incr r; !r in
  counter ()
(*=> 
18 |   let (counter @ portable) () = incr r; !r in
                                          ^
Error: This value is "contended"
         because it is used inside the function at file "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L05-portability/03-pure-closure-portable.ml", line 18, characters 27-42
         which is expected to be "portable".
       However, the highlighted expression is expected to be "uncontended". *)

(* 
The error says the captured `r` is `contended` (the capture rule at work), but
`incr` needs it `uncontended`. The two requirements collide, so the closure
cannot be portable.
*)
