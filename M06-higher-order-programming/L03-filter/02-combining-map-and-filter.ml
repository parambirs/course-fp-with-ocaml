(* 
A great deal of everyday list processing is "map, then filter" or "filter, then
map":
*)
let big_squares xs =
  xs
  |> List.map (fun x -> x * x)
  |> List.filter (fun y -> y > 10)
(*=> val big_squares : int list -> int list = <fun> *)

let _ = big_squares [ 1; 2; 3; 4; 5 ]
(*=> - : int list = [16; 25] *)

(* 
The pipeline operator `|>` is just function application written in the other
direction: `x |> f` is exactly `f x`. Notice that the pipeline reads top to 
bottom as a clear sequence of steps: start with the list, square, filter.

The alternative is nested calls:
*)
let big_squares xs =
  List.filter
    (fun y -> y > 10)
    (List.map (fun x -> x * x) xs)
(*=> val big_squares : int list -> int list = <fun> *)

(* 
Same answer, but you have to read inside-out: find `xs` at the deepest level,
then `map`, then `filter`. With three or more steps the inside-out version
becomes unreadable; the pipeline form keeps its clarity.
*)
