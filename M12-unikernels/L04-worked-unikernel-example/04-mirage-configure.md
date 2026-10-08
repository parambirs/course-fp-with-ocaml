`mirage configure`: generated artefacts
=======================================

Running `mirage configure -t hvt` reads the manifest and generates the rest of
the build context.

```sh
$ mirage configure -t hvt
$ ls
Makefile      config.ml     dune          dune-project
dune-workspace  mirage/     unikernel.ml
$ ls mirage/
suresh-hvt.opam  context       main.ml
```

The new files are:
- __`Makefiile`__ and the __dune files__ at the root orchestrate the build (
  `make depend` fetches the packages, `make` runs `dune build`).
- __`mirage/suresh-hvt.opam`__ lists the OCaml packages this configuration
  needs (the cohttp-mirage stack, the tcpip stack, mirage runtime, Lwt, and so
  on). The opam file is per-target; reconfiguring for unix writes `suresh-unix.opam`.
- __`mirage/main.ml`__ is the generated glue that instantiates the `Unikernel.Suresh`
  functor against the chosen backend implementations and exports the entry point
  Solo5 expects.

You write `unikernel.ml` (the application) and `config.ml` (the manifest); the 
rest is generated from the manifest. The boilerplate is regenerated from the 
manifest on every reconfigure.

