The build pipeline
==================

Building a MirageOS unikernel is a multi-stage pipeline. The starting point is a
small OCaml file called `config.ml`. This is _not_ the application; it is a
_manifest_ that describes which libraries the unikernel needs and how they 
should be wired together. The manifest uses combinators from the `mirage` 
package. The manifest for an HTTP service might say "a network stack on the
default network device, an HTTP server on top, hand the result to my application
functor".

You then run `mirage configure -t <target>`. The target picks the backend: `unix`
for a plain Unix process, `hvt` for Solo5 on KVM, `xen` for Solo5 on Xen, and so
on. The `mirage configure` command reads `config.ml`, decides which OCaml 
packages this configuration needs, and generates the build context:
- A __`Makefile`__ and the __dune build files__, at the project root.
- A __`mirage/` directory__ holding the generated pieces: a __`main.ml`__ that
  ties the application module to the chosen backend implementations (generated;
  you do not write it), and an __opam file__ named for the configuration, e.g.
  `hello-hvt.opam`, listing the packages this target needs.

The next stage is `make depend`, which locks and fetches those packages (MirageOS
builds their vendor dependencies into the project), and then `make`, which runs
`dune build`. The `dune build` is where the OCaml compiler does its real work:
it compiles the application source, the generated `main.ml`, and every library,
links them all into one image, and runs OCaml linker's dead-code elimination 
pass. The result is a statically-linked binary in `dist/<name>`.

!(02-pipeline.png)

Two things are interesting about this pipeline that we did not see in ordinary
OCaml development. First, the __specialisation__ happens at build time: the same
`unikernel.ml` can be configured for `unix` or `hvt` or `xen`, and each 
configuration gets a different set of backend libraries linked into the image.
The application code does not change; the wiring underneath does. Second, the
OCaml linker performs __whole-program dead-code elimination:__ any function that
no path through the application reaches is stripped out of the binary. This is
why the resulting image is only a few megabytes despite linking entire network
and storage stacks; only the parts those stacks actually exercise survive.

Specialisation by configuration
-------------------------------

- `unikernel.ml` is the application.
- `config.ml` is the manifest.
- `mirage configure -t <target>` picks the backend at build time.
- `dune build` plus the OCaml linker's __dead-code elimination__ strips
  everything the application does not reach.
