Uniqueness: the only reference
==============================

OCaml's GC takes the use-after-free problem off the table for _memory_. The
collector frees a block only when no live reference to it remains. A program
that holds a reference to a block is, by definition, _not_ in the situation
where the collector would free it. So "use after free" for GC-managed memory is
impossible.

The world of manually managed resources is wider. Some examples:
- A file descriptor obtained from `Unix.openfile`. The OS counts it. You must
  `Unix.close` it exactly once.
- A database connection from a connection pool. The pool counts it. You must
  return it exactly once.
- A buffer obtained from `Bigarray.Array1.create`. The kernel may have mapped it
  for DMA; closing twice corrupts the kernel's bookkeeping.
- A file allocated through C's `fopen` via the FFI. The C runtime counts it. You
  must `fclose` it exactly once.

For all of these, the garbage collector is not the manager. Until OxCaml, the
types could express that the value was a `Unix.file_descr`, but not that it
should be closed exactly once.

The traditional OCaml mitigation is an exception-safe wrapper like the 
`fun_protect` cleanup combinator from M10: `fun_protect close (fun () -> ...)`
closes on both exit paths. This works when the resource has a single owner. It
does not work when the resource is passed around the program, or stored in a
record, or captured in a closure: now the "exactly once close" discipline
becomes a property of the whole call graph, and there is no language-level help
to enforce it.

OxCaml's __uniqueness__ axis is the type-level fix. Like locality, it is a 
_mode_: it tracks whether any other reference to it still exists. The compiler
proves, for designated references, that they are the _only_ reference to their
target. An operation that woul be unsafe in the presence of aliasing becomes
safe once the compiler has ruled the aliases out.

The uniqueness axis
-------------------

OxCaml introduces an axis with two modes:
- __aliased__ (the default): the value may have any number of other live
  references. 
- __unique__: the value has no other live references. The compiler has _proven_
  this; we can do things that would be unsafe in the presence of aliasing.

The submoding is `unique ⊑ aliased`. A unique value can be used anywhere an
aliased value is expected, because "no aliases" is a stronger guarantee than
"may have aliases". The reverse coercion is rejected: you cannot promote an
`aliased` value to `unique`, not matter what; the compiler has no evidence that
other references do not exist.

Uniqueness extends transitively. If a record is `unique`, the parts you reach by
`r.field` are also expected to be unique (with one escape hatch). This means
uniqueness is _deep_: you cannot hide an alias in a sub-component.

Mode                Meaning                                   Aliases?
----                -------                                   --------
aliased (default)   Other references may exist                Yes
unique              Compiler has proven no other references   No

What the proof licenses
-----------------------

The proof licences three privileges, each unsafe under aliasing:
- __Free it__: If no other reference exists, deallocating the target cannot
  leave a dangling reference behind: there is nothing to dangle.
- __Move it__: Ownership can be handed to another part of the program outright.
  The receiver knows it now holds the only reference, with all the same 
  privileges; no copy is needed.
- __Update it in place__: If nobody else can see the value, mutating it is
  unobservable from outside. A "functional" update (build a new record from an
  old one) can safely reuse the old memory instead of allocating.

Aliasing is what makes these operations dangerous, so a proof of no-aliasing
makes them safe.