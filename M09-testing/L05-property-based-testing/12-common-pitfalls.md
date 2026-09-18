Common pitfalls
===============

1. __Too few properties.__ A function with one property that "passes" is barely
  more tested than a function without properties at all. State several. The
  conjunction is what constrains behaviour.

2. __Tautological properties.__ Watch for properties that hold of any function
  with the right type. `fun xs -> List.length (rev xs) >= 0` is true of every
  list. The property has to _exclude_ implementations.

3. __Properties that depend on the implementation.__ "rev allocates a new list"
  depends on the implementation, not the spec. Phrase properties in terms of
  _observable behaviour_.

4. __Too-narrow generators.__ If `QCheck.small_int` only produces 0-9 but the
  bug fires on `min_int`, the bug will not be caught. Default generators are
  reasonable; custom ones need thought.

5. __Confusing "passed 1000 cases" with "proved".__ PBT gives you evidence, not
  proof. A bug that fires on inputs with a specific shape (e.g. a deeply nested
  record) may evade 1000 random inputs. PBT is a _sieve_, not a verifier.
