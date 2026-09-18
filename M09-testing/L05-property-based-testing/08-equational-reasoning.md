Equational reasoning gives properties for free
==============================================

_Why_ this works so naturally in OCaml: in a pure functional language, every
law you can state in a textbook is a property you can hand to QCheck.

For lists:
- `List.length (xs @ ys) = List.length xs + List.length ys`
- `List.rev (xs @ ys) = List.rev ys @ List.rev xs`
- `List.map f (List.map g xs) = List.map (fun x -> f (g x)) xs`
- `List.fold_left f a (xs @ ys) = List.fold_left f (List.fold_left f a xs) ys`

For functions:
- `(fun x -> f (g x)) = compose f g`
- `id (f x) = f x`
- `f (id x) = f x`

For numeric operators:
- `x + y = y + x`
- `(x + y) + z = x + (y + z)`

Each one is a single line of OCaml turned into a QCheck property. The equational
nature of functional code means _the laws ARE the properties_. In an imperative
language you would write "compute lhs, store it; compute rhs, store it; compare."
This is the deepest reason testing-by-property is more popular in the FP world
than elsewhere.
