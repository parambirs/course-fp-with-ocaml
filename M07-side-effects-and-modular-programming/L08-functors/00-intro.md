# Functors

In OCaml, _functions from modules to modules_ are called _functors_, and they
are how the language expresses generic data structures and algorithms.

The name comes from category theory; in OCaml the practical meaning is narrower:
a functor takes one or more modules and produces a new module. Strictly speaking
OCaml functors live at the module level, not the value level: you cannot store
one in a list or return one from an `if`. They are parameterised modules, with
module-level parameters substituting for value-level ones.

The standard library uses functors everywhere. `Map.Make`, `Set.Make`, and 
`Hashtbl.Make` are all functors. When you want a map keyed by strings, you write
`module M = Map.Make(String)`; the result is a full map module specialised for
string keys.

## Why we need them

Most of the parameterisation we have done so far has been _parametric polymorphism_:
a function or type that works for any element type without knowing anything about
it. `List.map : ('a -> 'b) -> 'a list -> 'b list` is parametric in `'a` and `'b`;
it treats elements as opaque tokens and never looks inside them.

But many data structures cannot get away with that. A binary search tree of `'a`
needs to _compare_ values of `'a` to decide which side of a node to put them on.
A hash table needs to _hash_ keys and compare them for equality. A sorted set
needs an ordering. Parametric polymorphism alone does not give you a comparison
function or a hash function.

A `Map` keeps its keys in a __sorted balanced tree__, so `find` is O(log n), not
a linear scan. Each step in `find` compares the search key with the node's key
to decide left, right, or stop:
```
          2 -> "two"
         /          \
 1 -> "one"        3 -> "three"

find 3:  compare 3 2 > 0  ->  go right  ->  found
find 1:  compare 1 2 < 0  ->  go left   ->  found
```

A polymorphic map would treat its keys as opaque tokens and never look inside
them. The comparison has to be handed in from outside. That is precisely what
the argument module to `Map.Make` provides.

Here is where functors come in. A functor takes as input a module providing the
required operations (`compare`, `hash`, whatever) and produces a new module: the
data structure specialised to that input. The input module is the _parameter_; 
the output module is the _instantiation_. You apply the functor by passing it an
argument module, exactly like calling a function.
