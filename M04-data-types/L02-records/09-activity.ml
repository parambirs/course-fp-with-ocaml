(* 
Define a record type `book` with fields `title : string, author : string, year : int`. 
Create one. Define a function `book_title` that returns the title.
*)
type book = { title : string; author : string; year : int }

let my_book = { title = "A tour of C++"; author = "Stroustrup"; year = 2018 }

let book_title b = b.title
(* OR *)
let book_title { title; _ } = title
(*=> val book_title : book -> string = <fun> *)

let _ = book_title my_book
(*=> - : string = "A tour of C++" *)

(* 
The `_` at the end of `{ title; _ }` is important. Without it, the pattern
`{ title }` would mean "a record with _only_ the `title` field", and the 
compiler would warn that the other fields are not mentioned. The trailing `_`
says explicitly "yes, I know there are other fields; I do not care about them".
Use it whenever you destructure a subset of fields.
*)
