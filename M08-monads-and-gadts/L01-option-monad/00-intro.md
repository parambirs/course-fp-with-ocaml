_Monad_ is a small design pattern for _sequencing computations of a particular
shape_ without writing the plumbing by hand.

_GADTs_ is a type-system feature for giving variants more precise types.

For programming, a monad is just a _type_ plus two operations (`return` and 
`bind`) that let you chain computations of one shape cleanly. OCaml has a 
`let*` syntax for them.

Monad pattern has an unusually clean paper trail. Eugenio Moggi, a semanticist,
showed in 1989 that a single categorical structure could describe computational
effects (exceptions, state, I/O) in a uniform way. Philip Wadler read the
mathematics and saw a programming technique: his 1992 paper _The essence of
functional programming_ showed working interpreters where adding error handling
or state meant changing a few lines around an unchanged core, and monads jumped
from category theory into Haskell, then into every functional language.
