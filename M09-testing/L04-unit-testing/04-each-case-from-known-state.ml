(* 
Each case from a known state:

When the code under test is _stateful_ (a mutable stack, a file, a connection),
each case must start from a known state, or cases contaminate one another. The
OCaml idiom is simple: a helper that builds a fresh value, called at the top of
every case.
*)
exception Empty

module Stack = struct
  type 'a t = { mutable items : 'a list }

  let create () = { items = [] }
  let is_empty s = s.items = []
  let push x s = s.items <- x :: s.items

  let pop s =
    match s.items with
    | [] -> raise Empty
    | x :: rest ->
        s.items <- rest;
        x

  let peek s =
    match s.items with [] -> raise Empty | x :: _ -> x
end

(* 
Every operation takes a `Stack.t`, so each case can `Stack.create ()` its own.
Empty-stack `pop`/`peek` _raise_ `Empty`, which gives us an error path to test.
*)

(* 
Positive and negative cases: 

A good suite tests both what the function should _accept_ and what it should
_reject_. Positive cases check normal behaviour; negative cases check the error
paths, which is where most production bugs actually hide.
*)
open OUnit2

let test_lifo _ =
  let s = Stack.create () in
  Stack.push 1 s;
  Stack.push 2 s;
  Stack.push 3 s;
  assert_equal ~printer:string_of_int 3 (Stack.pop s);
  assert_equal ~printer:string_of_int 2 (Stack.pop s);
  assert_equal ~printer:string_of_int 1 (Stack.pop s)

let test_pop_empty_raises _ =
  let s = Stack.create () in
  assert_raises Empty (fun () -> Stack.pop s)

let suite =
  "stack"
  >:::  [
          "LIFO order" >:: test_lifo;
          "pop empty raises" >:: test_pop_empty_raises;
        ]

(* 
`test_lifo` makes several assertions on one setup: that is fine, it is one
behaviour (LIFO) expressed with several checks, and the report still names the
line that failed.

`assert_raises` takes a _thunk_, `fun () -> Stack.pop s`, not `Stack.pop s`: the
framework needs an un-evaluated computation it can wrap in its own `try ... with`,
so it can catch the exception and compare it.
*)
