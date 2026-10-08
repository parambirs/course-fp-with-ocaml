`dune build`: the unikernel ELF
===============================

`make depend` locks and fetches the OCaml packages listed in `mirage/suresh-hvt.opam`
(MirageOS builds vendor their dependencies into the project), and `make` then
runs `dune build`. The dune step is where the OCaml compiler does the heavy
lifting: compile `unikernel.ml`, compile `main.ml`, compile every dependent
library, link them all into one static image, run whole-program dead-code
elimination.

```
$ make depend
$ make
dune build --profile release --root . dist
$ ls dist/
suresh.hvt
$ file dist/suresh.hvt
dist/suresh.hvt: ELF 64-bit LSB executable, ARM aarch64,
  statically linked, with debug_info, not stripped
$ ls -lh dist/suresh.hvt
-rwxr-xr-x  1 kc kc  17M  suresh.hvt
$ strip dist/suresh.hvt          # drop debug symbols
$ ls -lh dist/suresh.hvt
-rwxr-xr-x  1 kc kc  7.6M  suresh.hvt
```

- The output is a __single ELF binary__, statically linked. No shared libraries.
  No dynamic loader. (It says `aarch64` because this was built on an ARM host.)
- As built it is 17MiB, but most of that is debug symbols; `strip` brings it to
  __~7.6MiB__ for a minimal HTTP unikernel. That is in the ballpark MirageOS
  quotes for serious examples; the mirage.io HTTPS server is around 10MiB.
- Separately from stripping, the linker's __dead-code elimination__ already
  removed every library function the app does not reach. The cohttp library is
  large; only the pieces this unikernel exercises survive into the image at all.
