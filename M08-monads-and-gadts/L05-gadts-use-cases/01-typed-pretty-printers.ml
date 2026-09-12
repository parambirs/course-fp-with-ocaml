(* 
The common thread across all examples in this module is _type witnesses_. Where
an ordinary value carries data, a witness is a value whose runtime shape is
uninteresting but whose _type_ carries information the program needs at compile
time. GADTs are how OCaml encodes witnesses naturally.
*)

(* 
Typed pretty-printers:

Suppose you want one function `show` that pretty-prints any value whose type
you know at compile time. With ordinary variants you would write a separate
`show_int`, `show_string`, `show_list`, and so on. With a GADT _witness_ of
OCaml types, you can have one `show`:
*)
type _ ty =
  | T_int : int ty
  | T_string : string ty
  | T_bool : bool ty
  | T_pair : 'a ty * 'b ty -> ('a * 'b) ty
  | T_list : 'a ty -> 'a list ty

let rec show : type a. a ty -> a -> string =
  fun t v ->
    match t with
    | T_int -> string_of_int v
    | T_string -> "\"" ^ v ^ "\""
    | T_bool -> string_of_bool v
    | T_pair (a, b) -> 
        let x, y = v in
        "(" ^ show a x ^ ", " ^ show b y ^ ")"
    | T_list t' ->
        "[" ^ String.concat "; "  (List.map (show t') v) ^ "]"
(*=> val show : 'a ty -> 'a -> string = <fun> *)

(* 
`'a ty` is a _witness_ for type `'a`: `show t v` renders the value that `t`
describes. Each case of `show` below refines the type and unpacks the value
accordingly.
*)
let _ = show T_int 42
(*=> - : string = "42" *)

let _ = show (T_pair (T_int, T_string)) (3, "hi")
(*=> - : string = "(3, \"hi\")" *)

let _ = show (T_list T_int) [ 1; 2; 3 ]
(*=> - : string = "[1; 2; 3]" *)

(* 
The function `show` takes a witness `t : 'a ty` plus a value `v : 'a`. The key
trick: when we pattern-match on `t`, each case refines `'a` to the specific
concrete type the constructor witnesses.

In the `T_int` case, `'a = int`, so `v : int`, and we call `string_of_int v`.

In the `T_pair (a, b)` case, `'a = 'b * 'c` for some types `'b` and `'c` that
match the sub-witnesses, so we can destructure `v` as a pair and recursively
show each side.

Without GADTs, no single function could have its parameter type depend on the
value of an earlier argument. The first argument's _value_ (which constructor
of `ty`) determines the second argument's _type_. That dependency is what GADTs
encode.

This pattern is used heavily in serialisation libraries and `type-conv`-style
deriving infrastructure: you derive a value of type `'a ty` for your record
type, then use it to serialise, deserialise, generate test cases, or print
values, all without writing the code by hand.
*)
