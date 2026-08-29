(* 
Point-free style: express a function as a composition of others **without**
naming the argument.
*)
let compose f g = fun x -> f (g x)
let process = compose (fun x -> x * 2) (fun x -> x + 1)

let _ = process 5
(*=> - : int = 12 *)

(* 
`process` doesn't mention its argument explicitly. The "points" are the function
arguments; we are programming without them.

- Some love point-free; some find it cryptic.
- Pragmatic rule: use it when the composition is *obvious*; name the argument when
  there's any twist (a condition, a destructuring)
- Readability beats cleverness.
*)

(* 
A nice middle ground: the pipeline form `xs |> f |> g |> h` is _locally_ 
point-free (none of `f`, `g`, `h` name their argument explicitly inside the
pipeline), but you still get to give a name to the initial value (`xs`). This
is often the right blend of clarity and brevity.
*)
let normalize_words text =
  text
  |> String.lowercase_ascii
  |> String.split_on_char ' '
  |> List.filter (fun s -> s <> "")
  |> List.map String.trim
(*=> val normalize_words : string -> string list = <fun> *)

let _ = 
  normalize_words
    "  Hello World  "
(*=> - : string list = ["hello"; "world"] *)

(* 
This pattern is the bread-and-butter of higher-order programming in OCaml (and
in F#, Elixir, and other languages with `|>`). It is worth getting fluent in.
*)
