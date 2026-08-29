(* 
Write `sum_of_even_squares : int list -> int` that returns the sum of the 
squares of the even elements of a list. Use `|>` and at least two of `List.map`, 
`List.filter`, `List.fold_left`.
*)
let sum_of_even_squares xs = 
  xs
  |> List.filter (fun x -> x mod 2 == 0)
  |> List.map (fun x -> x * x)
  |> List.fold_left (+) 0
(*=> val sum_of_even_squares : int list -> int = <fun> *)
