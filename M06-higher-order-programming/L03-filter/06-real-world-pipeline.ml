(* 
Filter and map together let you express SQL-style "select fields where condition
holds" queries very compactly.

Suppose we have a list of books:
*)
type book = { title : string; year : int; pages : int }

let library =
  [
    { title = "OCaml"; year = 2020; pages = 350 };
    { title = "Rust"; year = 2024; pages = 600 };
    { title = "Old"; year = 1985; pages = 200 };
    { title = "Recent"; year = 2023; pages = 50 };
  ]
(* val library : book list = ... *)

let modern_long =
  List.filter
    (fun b -> b.year >= 2020 && b.pages > 100)
    library
(*=>
val modern_long : book list =
  [{title = "OCaml"; year = 2020; pages = 350};
   {title = "Rust"; year = 2024; pages = 600}]  *)

let _ =
  List.map
    (fun b -> b.title)
    modern_long
(*=> - : string list = ["OCaml"; "Rust"] *)

(* 
The same query in SQL would be `SELECT title FROM library WHERE year >= 2020 AND
pages > 100`. This filter-then-map pattern (sometimes called _select-where_ in
database lingo, or _project-select_ in relational algebra) is common.

With `filter_map` the same thing collapses to one call:
*)
let _ =
  List.filter_map
    (fun b -> if b.year >= 2020 && b.pages > 100 then Some b.title else None)
    library
(*=> - : string list = ["OCaml"; "Rust"] *)
