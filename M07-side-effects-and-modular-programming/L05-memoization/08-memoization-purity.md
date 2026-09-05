# Memoization presumes purity

The whole trick (cache the answer; on a repeat call, return the cached answer)
is _only sound_ if the function is __pure__: same input, same output, no side
effects.

OCaml does not track purity in the type system. (Haskell does; that is one of
its defining features). Memoizing in OCaml is a _you-the-author_ judgement: 
you have to know your function is pure before you wrap it. The compiler will not
catch a memoized side-effecting function for you; the program will just behave
strangely.
