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

let () = run_test_tt_main suite
