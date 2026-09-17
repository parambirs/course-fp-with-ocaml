Hello World! project using Dune
===============================

Installing Dune
---------------

On my machine, `dune` installed via `opam` didn't work (dune commands crashed 
with SEGFAULTs). However, `dune` installed via `brew` worked fine.

```
brew install dune
```

Creating a Dune project
-----------------------

```
dune init proj dune-hello
```

Running Dune project
--------------------

```
> dune exec bin/main.exe
Hello, World!                     
```

Running tests
-------------

```
> dune runtest
```

```
> dune runtest --watch
```

Dune help
---------

```
> dune --help
```
