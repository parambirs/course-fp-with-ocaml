# Every .ml file is a module

Inside a real OCaml project, you do not usually write `module Foo = struct ... end`
to make a module called `Foo`. You write a file called `foo.ml`. The compiler
automatically wraps the file's contents in a structure and exposes it as the
module `Foo`.

This is how the standard library is structured: there is a `list.ml` in the OCaml
source tree that exposes the `List` module, a `string.ml` for `String`. 

Your project will look the same: you have a `parser.ml`, a `pretty_printer.ml`,
a `cache.ml`, each becoming `Parser`, `Pretty_printer`, `Cache` to the rest of
the program.

In this course, because we are writing examples that run in toplevel, we use
the inline `module M = struct ... end` form. In your projects, you will write
the contents directly in a `.ml` file and the file system will do the wrapping
for you.
