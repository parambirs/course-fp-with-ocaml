Real programs need _structure_. Names collide: every module wants to define
`length`, every module wants to define `to_string`, every module wants to define
`map`. Implementations have internal helpers that no caller should depend on.
Two libraries written by different teams need to coexist without clashing.

OCaml's answer to all of this is the _module system_.

A module is a named collection of definitions (values, types, exceptions, even
sub-modules) that you can refer to as a unit. The standard library you have been
using is a tree of modules: `List`, `String`, `Array`, `Option`, `Map`, and so
on. 
