_Generalized Algebraic Data Types_, almost always abbreviated _GADTs_, are a
more advanced type-system feature. They show up in serious OCaml code whenever
you want the compiler to do more work for you.

- Ordinary variants: "value is one of a finite set of cases"
- GADTs add: "and each case can have a _different_ type index"

Practical consequence: wrong combinations become type errors, not runtime crashes.
