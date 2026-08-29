(* 
The pipeline operator `|>` is defined, in its entirety, like this:

    let (|>) x f = f x

`x |> f` is exactly `f x`. Pipelining a _chain_ of functions transforms how the
code reads. The only reason it exists: write chains in the order they happen,
instead of inside-out.
*)

(* 
Consider a function pipeline (e.g. "split text into words, then drop the short
ones, then lowercase them, then count the distinct ones"). 

Written with `|>`:
*)
let _ =
  [ 1; 2; 3; 4; 5 ]
  |> List.map (fun x -> x * x)
  |> List.filter (fun y -> y > 5)
  |> List.fold_left (+) 0
(*=> - : int = 50 *)
(* 
The visual order of the code matches the logical order of the computation. That
is the entire point of `|>`.
*)

(* 
Without `|>`: parens and reading right-to-left
*)
let _ =
  List.fold_left (+) 0
    (List.filter
        (fun y -> y > 5)
        (List.map (fun x -> x * x) [ 1; 2; 3; 4; 5 ]))
(*=> - : int = 50 *)
(* 
To follow what this does, you have to find the innermost expression (the list
literal), then mentally unwrap each layer outward. That is backwards from how
the computation actually proceeds. For a chain of two or three steps it is
tolerable; for five or ten it is awful.
*)

(* 
If you have programmed in a Unix shell, `|>` is exactly the shell's `|`: each
step receives the output of the previous step as its input, and you write the
steps in the order they happen.
*)
