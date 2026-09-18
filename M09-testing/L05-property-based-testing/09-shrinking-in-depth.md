Shrinking, in depth
===================

Why shrinking matters
---------------------

When a generator finds a counterexample, it almost never finds the _minimal_
one. The reported failure should be "`[3]`", not "`[42; -17; 0; 3; 99; -2; 8]`".

Shrinking is the process of _minimising_ the failing input while preserving the
failure:
1. Start with the witness the generator found.
2. Propose a smaller candidate (drop an element, halve a number, ...).
3. Re-run the property on the candidate.
4. Candidate fails: recurse from it. Passes: try another cut.
5. Stop when no reduction still fails.

The result is a _local minimum_ of "things that still fail". Not necessarily
the globally smallest, but small enough.

How QCheck shrinks each type
----------------------------

QCheck's built-in `arbitrary`s come with shrinking baked in. The default
behaviour for the standard types:

**Integers.** Shrink toward zero. Given `n = 42`, try `0`, then `21`, then `32`
(half-way), and so on by bisection. If the bug fires only on negative numbers,
the shrinker walks `-42` -> `0` -> `-21` -> ..., converging on the smallest
negative that still fails (often `-1`).

**Booleans.** Shrink `true` to `false`. (`false` is the "smaller" value in
QCheck's convention, by alphabetical/numerical order of constructors).

**Strings.** Shrink by deleting characters; once minimum-length is reached, 
shrink each remaining character (toward `a` or similar). 

**Lists.** Shrink in two phases:
  1. _Structural._ Try dropping single elements, then pairs, then halves. A 
    failing list of length 7 might shrink to length 6, then 4, then 2, then 1.
  2. _Element-wise._ Once the list is at its minimum length, shrink each element
    individually (using the element's shrinker).

**Pairs, options.** Shrink each component independently, then the whole.

**Sum types.** If a value is `Some x`, try `None`. If it is `Inr y`, try 
`Inl ...`. Then recurse into the component.

The shrinkers compose: `QCheck.(list (pair int (option string)))` inherits a
shrinker that descends into the list, then into each pair, then into each
`option`, then into the integer or string, all by minimising at each level.

The integer-shrink-toward-zero heuristic
----------------------------------------

When QCheck shrinks an integer, it does _not_ try every smaller value; it
bisects toward zero. The sequence for `n = 100`:

    100 -> 0 (try the limit)
    100 -> 50 (try the halfway point)
    100 -> 75
    ...

If `0` already fails the property, the shrinker reports `0` and stops. If `0`
passes but `50` fails, the search converges between `0` and `50`. The result is
logarithmic in the magnitude of the original number, which means even very large
counterexamples shrink to small ones in a handful of steps.

The heuristic _is_ a heuristic: it can miss the true minimum. If the bug fires
only on prime numbers and the bisection avoids primes, the shrunk witness might
be larger than the smallest failing prime.

When you need a custom shrinker
-------------------------------

If you build a custom generator with `QCheck.make` and do not pass a shrinker,
the resulting arbitrary has _no_ shrinking: QCheck reports the original failing
input verbatim, however large. The optional `~shrink` argument fixes that; it
takes a function from a failing value to the candidates to try in its place,
usually a few lines built from the `QCheck.Shrink` helpers. 

Why "smallest failure" is more useful than "first failure"
----------------------------------------------------------

The original QuickCheck paper made the point that _random testing without
shrinking_ is much less useful than random testing _with_ shrinking, even though
the random-generation work is the same. The reason: programmers don't care about
a 200-character string that crashes the parser; they care about _which character_
in that string caused the crash. Shrinking turns "huge counterexample" into 
"minimal counterexample", which is what a debugger needs.
