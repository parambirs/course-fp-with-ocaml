Paths through the spec
======================

When a specification has a requires clause, or otherwise describes different
treatments for different inputs, the described conditions combine, and each
_combination_ is a region deserving a test. Consider:

```ocaml
(** [pad n c s] is [s], extended on the left with copies of
    [c] to length [n]; [s] itself if [String.length s >= n].
    Requires: [n >= 0]. *)
val pad : int -> char -> string -> string
```

Two conditions structure this spec: is `n` greater than the length of `s`, or
not; and is `s` empty, or not. Two binary conditions give four "paths through
the specification", and the boundary `n = String.length s` rides along:

n vs length s     s           Input             Expected
-------------     -           -----             --------
n >               non-empty   pad 5 '0' "42"    "00042"
n >               empty       pad 3 'x' ""      "xxx"
n <               non-empty   pad 2 '0' "1234"  "1234"
n = (boundary)    non-empty   pad 4 '0' "1234"  "1234"
n = 0 (boundary)  empty       pad 0 'x' ""      ""

The requires clause (`n >= 0`) marks inputs _not_ to test
