Why test a type-safe program?
=============================

_What kind of bugs does the type system structurally fail to catch?_ And what
do you do about those bugs? The answer is "types and tests are complementary".
Types catch _type errors_. Tests catch _behaviour_.

The sort that does not sort
---------------------------

Here is an example to keep in mind for the rest of this module:
```ocaml
let sort (xs : 'a list) : 'a list = xs
let _ = sort [ 3; 1; 2] (* = [ 3; 1; 2 ] *)
```

This is a function called `sort`, of type `'a list -> 'a list`, that takes a list
and returns "a sorted version" of it. The OCaml compiler is entirely happy. The
types check.

It does not sort.

There is nothing wrong with it according to OCaml's type checker, because the
_type_ of "a function that takes a list and returns a list" says nothing about
_which_ list. The identity function has that type. So does `List.rev`. The type
system has been completely satisfied by a totally wrong program.

What types catch by construction
--------------------------------

- **Type errors**: passing an `int` where a `string` was expected; applying a
  non-function; mixing `int` and `float` without conversion.
- **Exhaustiveness warnings**: `match` without a case for the empty list, for
  `None`, or for some constructor of a variant.
- **Use-before-definition**: variables not yet bound; recursive references 
  without `let rec`.
- **Forced shapes**: `'a -> 'a` is so polymorphic that only the identity inhabits
  it (up to non-termination). The technical name is _parametricity_; rare but real.

The last item, parametricity, deserves a moment. A function of type `'a -> 'a`
has _no other choice_ than the identity function (modulo doing nothing forever,
raising an exception, etc.). The type itself rules out everything else: the
function cannot inspect the input (it does not know `'a`), cannot construct a
new `'a` out of thin air (only the input has type `'a`), and must return 
something of type `'a` (only the input has that type). So the type _forces_ the 
implementation, up to obvious caveats. This is a real case where the type
catches behaviour. But it is rare. It happens only at the boundaries: at 
functions whose type is so polymorphic that very few implementations satisfy it.
Most useful code has types that do not pin down behaviour anywhere near this
tightly.

What types do not catch
-----------------------

- **Behaviour bugs**: well-typed functions that produce the wrong output. The
  `sort` example.
- **Performance regressions**: a well-typed sort is allowed to be O(n^3); the
  type is the same as O(n log n).
- **I/O mismatches**: a function may read a file and parse it wrong; the result
  type is the same.
- **Integration bugs**: two well-typed components, plugged together, may interact
  in an unintended way.
- **Resource leaks**: leaving a file open, never closing a connection. The type
  does not record "is closed".
- **Off-by-one errors, sign mistakes, swapped arguments of the same type, ...**

The "swapped arguments of the same type" is the most common behaviour bug in a 
strongly typed codebase. If a function takes two `int`s, one meaning "index" and
the other meaning "length", the type checker has no way to tell you which is 
which at a call site.

OCaml has tools that close some of this gap (labelled arguments, records-with-
field-names, units of measure via newtype wrappers). But the type system does
not, on its own, prevent the mistake. You catch it by writing tests that drive
the function on examples whose answers you know.

What types DO buy you, even with tests
--------------------------------------

A typed language _reduces the surface area you have to test_. 

In Python or JavaScript, every function you write has to be tested against 
malformed input: what happens when a string is passed instead of an int, what 
happens when `None` is passed instead of a list, etc. Whole test suites exist 
just to confirm that a function rejects nonsense and produces sensible errors.

In OCaml, those tests do not exist, because the type checker rules out the
situations they would test. You write tests against _behaviour on well-typed
input_, which is a smaller surface.



