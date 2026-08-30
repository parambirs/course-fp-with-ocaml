(* 
Write a function

    unzip : ('a * 'b) list -> 'a list * 'b list

that splits a list of pairs into a pair of lists, preserving order: the first 
list holds every first component, the second list every second component. For 
example, `unzip [(1, 'a'); (2, 'b'); (3, 'c')] = ([1; 2; 3], ['a'; 'b'; 'c'])`.

(Hint: destructure the recursive call's result with a 
`let (xs, ys) = ... in ...` pattern.)

The standard library calls this `List.split`
*)
let rec unzip l = 
  match l with
  | [] -> ([], [])
  | (x, y) :: rest ->
      let (xs, ys) = unzip rest in
      (x :: xs, y :: ys)
(* val unzip : ('a * 'b) list -> 'a list * 'b list = <fun> *)
