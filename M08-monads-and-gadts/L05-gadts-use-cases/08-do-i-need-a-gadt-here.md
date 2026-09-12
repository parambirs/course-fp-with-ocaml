# Do I need a GADT here?

Most code is better served by plain records and variants. Before reaching for
the heavier machinery, a short checklist:

- Do different cases need to carry _different_ type information? (If no: ordinary
  variant)
- Will the compiler reject an illegal construction _and_ can I name a concrete
  bug class that this prevents? (If no: not worth the cost)
- Am I building a small embedded language or a typed-witness API? (If yes: GADTs
  are likely the right tool).
- Is the complexity proportional to the safety win? (Always check)

Most real OCaml code never needs GADTs. The small fraction that does (typed DSLs,
query builders, the format-string code in the stdlib) uses them heavily. We need
to learn to know when they are right; that is the goal, not to make GADTs the 
default.
