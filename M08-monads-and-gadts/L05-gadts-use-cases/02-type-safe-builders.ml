(* 
A _builder_ lets you assemble a value piece by piece while the type of the
partial value changes as you go. A small SQL-style query is the classic example:
the type parameter tracks the _current row type_, exactly as a SQL result schema
does.
*)

(* 
A type-safe query builder
*)
type _ query =
  | From : 'row list -> 'row query
  | Where : 'row query * ('row -> bool) -> 'row query
  | Select : 'row query * ('row -> 'col) -> 'col query
(* 
`From rows`: a query over a table of `'row`s
`Where (q, p)`: keep the rows of `q` that pass `p`; row type unchanged
`Select (q, f)`: project each row through `f`; row type becomes `'col`
*)

let rec run : type a. a query -> a list = function
  | From rows -> rows
  | Where (q, p) -> List.filter p (run q)
  | Select (q, f) -> List.map f (run q)
(*=> val run : 'a query -> 'a list = <fun> *)
(* 
`run` interprets the pipeline: `From` yields the rows, `Where` filters them,
`Select` projects each one.
*)

type emp = { name : string; dept: string; salary: int }

let staff = 
  [
    { name = "Asha"; dept = "Eng"; salary = 120 };
    { name = "Ravi"; dept = "Ops"; salary = 90 };
    { name = "Meera"; dept = "Eng"; salary = 150 };
  ]

let top_eng : string query =
  Select
    ( Where
        ( From staff,
          fun e -> e.dept = "Eng" && e.salary > 100),
      fun e -> e.name )
(*=>
val top_eng : string query =
  Select (Where (From [<poly>; <poly>; <poly>], <fun>), <fun>) *)

let _ = run top_eng
(*=> - : string list = ["Asha"; "Meera"] *)

(* 
The type catches a bad filter
*)
let _ = Where (From staff, fun s -> s = "Eng")
(*=> 
Error: This constant has type string but an expression was expected of type
         emp *)

(* 
- `Where`'s predicate must match the query's _current_ row type.
- A filter written against the wrong column type is a compile error, not a 
  runtime query failure.
*)
