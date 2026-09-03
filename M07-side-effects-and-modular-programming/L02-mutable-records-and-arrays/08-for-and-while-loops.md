# for and while loops

OCaml has imperative loops, and they live in the language precisely to go with
arrays and mutation. They are not the _only_ way to write iteration, and they
are not the default; but when you reach for an array, you usually reach for a
loop alongside it.

The two forms:

```ocaml
for i = lo to hi do
  body
done

for i = hi downto lo do
  body
done

while condition do
  body
done
```

`for i = lo to hi do body done` runs `body` once for each `i` from `lo` to `hi`
_inclusive_.

`for i = hi downto lo do body done` is the reverse.

`while condition do body done` runs the body repeatedly while the condition is
true.

All three are _expressions_ of type `unit`. The body must itself be of type
`unit`. A loop whose body returns some other type triggers a warning, the same
way a sequence does: the value is being discarded.
