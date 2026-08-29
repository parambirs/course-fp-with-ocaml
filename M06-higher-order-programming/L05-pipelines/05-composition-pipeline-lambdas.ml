(* 
When to use composition/pipeline/explicit lambdas?

Suppose we want to add `1` to every element of a list:
*)

(* (1) explicit *)
let f1 xs = List.map (fun x -> x + 1) xs

(* (2) partial application + map *)
let f2 = List.map ((+) 1)

(* (3) pipeline (only useful when there's a chain) *)
let f3 xs = xs |> List.map ((+) 1)

(* 
All three have the type `int list -> int list`. Which to prefer?

- `f1` is the most explicit
  The lambda makes the per-element operation visually clear. Good for code that
  someone unfamiliar with idiomatic OCaml will read.

- `f2` is point-free
  Clean and concise, but requires the reader to know that `(+) 1` is "add 1".
  Good for short functions in contexts where this idiom is established.

- `f3` is a pipeline for one step
  Almost always overkill. Use the pipeline when there are *three or more* steps;
  below that threshold it adds visual noise without paying back.

The threshold is a matter of taste, but "three or more steps before reaching for
`|>`" is a reasonable rule. 

The exception: if there is any sense in which the data is the "subject" of the
sentence and the functions are "verbs" being applied to it, pipelining one step
can still be clearer. Use your judgment; do not pipe everything by reflex.
*)

(*
Example: Suppose we have a list of records and want to compute the average age
of adults:
*)
type person = { name : string; age : int }

let people =
  [
    { name = "Ada"; age = 36 };
    { name = "Bob"; age = 17 };
    { name = "Cleo"; age = 24 };
    { name = "Dan"; age = 12 };
  ]

let average_adult_age people =
  let ages =
    people
    |> List.filter (fun p -> p.age >= 18)
    |> List.map (fun p -> p.age)
  in
  match ages with
  | [] -> None
  | _ ->
      let total = List.fold_left (+) 0 ages in
      let count = List.length ages in
      Some (float_of_int total /. float_of_int count)
(*=> val average_adult_age : person list -> float option = <fun> *)

let _ = average_adult_age people
(*=> - : float option = Some 30. *)
