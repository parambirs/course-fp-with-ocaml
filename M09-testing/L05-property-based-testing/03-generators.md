Generators
==========

The library's interesting work is in its generators. A `QCheck.arbitrary 'a` is
a value bundling three things: a random producer of `'a` values, a _printer_
(for failure messages), and a _shrinker_.

The basic generators are:
- `QCheck.int`: a uniformly random `int`.
- `QCheck.small_int`: small positive `int`s (handy for sizes).
- `QCheck.bool`: `true` or `false`.
- `QCheck.string`: a random string.
- `QCheck.float`: a random `float`, including `infinity` and `nan` (but only
  rarely; do not count on a run hitting them).

And combinators that build bigger generators out of smaller ones:
- `QCheck.list g`: a list of values from `g`.
- `QCheck.array g`: an array of values from `g`.
- `QCheck.pair g1 g2`: a pair.
- `QCheck.option g`: `None` half the time, `Some (g ())` the rest.
- `QCheck.oneof [g1; g2; ...]`: pick one of the given generators.
- `QCheck.map f g`: produce `f (g ())`.

These compose: `QCheck.(list (pair int string))` is a generator for random lists
of (int, string) pairs.

```ocaml
let gen_int_pair_list : (int * string) list QCheck.arbitrary =
  QCheck.(list (pair int string))
```

Each test you write picks a generator that matches the type of input the 
function under test expects, and that is most of the configuration work.
