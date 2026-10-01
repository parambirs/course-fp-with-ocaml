Comparison to C's `FILE *`
==========================

Here is the protocol C gives you:

```C
FILE *fopen(const char *path, const char *mode);
size_t fread(void *ptr, size_t size, size_t count, FILE *stream);
int fclose(FILE *stream);
```

Nothing in these types say "pair `fopen` with `fclose` on every path", "do not
keep the pointer", or "do not close twice". The protocol lives in the 
documentation, and every C codebase re-implements the bracket by hand, with
`goto cleanup` chains and code review standing in for the type checker. The libc 
runtime checks are partial at best.

The OxCaml bracket moves the whole protocol into one type:

```ocaml
val with_handle : string -> (t @ local -> 'a) @ once -> 'a
```

Pairing is the library's code, written once. Retention is a locality error. 
Double-close has no syntax. The type checker is the code review.

C vs the OxCaml bracket
-----------------------

Property            C `FILE *`                `with_handle`

open/close paired   discipline, every path    the bracket, incl. exceptions
handle retention    compiles, crashes later   locality error
double close        undefined behaviour       unwritable: no close
bugs found at       runtime, in production    compile time, or unwritable
