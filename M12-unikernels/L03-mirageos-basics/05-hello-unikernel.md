Hello Unikernel
===============

The simplest MirageOS unikernel is something that, every second, logs the word
"hello" and exits after a few iterations. 

```ocaml
(* unikernel.ml *)
open Lwt.Syntax

let start () =
  let rec loop = function
  | 0 -> Lwt.return_unit
  | n ->
      Logs.info (fun f -> f "hello");
      let* () = Mirage_sleep.ns (Duration.of_sec 1) in
      loop (n - 1)
  in
  loop 4
```

The `open Lwt.syntax` at the top brings `let*` into scope, the binding operator
you defined for the option monad and the state monad. Lwt is a third instance of
the same pattern: a __concurrency monad__. An `'a Lwt.t` is a computation that
will eventually deliver an `'a`, `Lwt.return` wraps a value, and `let* () = e in ...`
reads "wait for `e` to finish, then continue".

A few things worth noticing:
- `Mirage_sleep.ns` is a platform service. The application calls one name; 
  _which implementation_ answers (the Unix one, the Solo5 one) is decided by
  which backend packages `mirage configure -t <target>` selects, and resolved
  when the image is linked. 
- The body uses `Lwt`, the cooperative-concurrency library, and `Logs`, the
  structured logging library. Both are normal OCaml packages; in a Linux process
  they would do the same thing they do here. (In the wild you will also see
  Lwt's bind written as the infix `>>=` from `Lwt.Infix`, the same shape as the
  QCheck-generator `>>=` in property-based testing; `let*` is the binding form
  of the same operator.)
- The entry point is a `start` function. The build pipeline (via the generated
  `main.ml`) calls it.
- There is no `main`. There is no `printf` to stdout. There is no Unix shell
  waiting for the binary's exit status. The image is the program, and `start` is
  the only entry point.

Hello is too small to show the `functor` side of MirageOS: it consumes no real
device. The moment an application takes a device worth abstracting (an HTTP 
server, a key-value store, a network stack), it is written as a functor over
that device's signature, and `mirage configure` picks the implementation.

Configured for the __Unix backend__ (`mirage configure -t unix`), the build
produces a `dist/hello` executable. Running it on a Linux host gives output like:
```
2024-11-25T17:04:16+05:30: [INFO] [application] hello
2024-11-25T17:04:17+05:30: [INFO] [application] hello
2024-11-25T17:04:18+05:30: [INFO] [application] hello
2024-11-25T17:04:19+05:30: [INFO] [application] hello
```

That is the unikernel running as a plain Linux process. Convenient for 
development; useful for debugging; not the production target.

Configured for the __hvt__ backend (`mirage configure -t hvt`), the build
produces `dist/hello.hvt`, which is a Solo5 image. You run it with 
`solo5-hvt -- dist/hello.hvt`, and the output is:
```
            |      ___|
  __|   _ \  |  _ \ __ \
\__ \  (    | (    |   |
____/ \___/ _|\___/____/
Solo5: Bindings version v0.9.0
Solo5: Memory map: 512 MB addressable:
Solo5:   reserved @ (0x0 - 0xfffff)
Solo5:       text @ (0x100000 - 0x1c4fff)
Solo5:     rodata @ (0x1c5000 - 0x1f5fff)
Solo5:       data @ (0x1f6000 - 0x289fff)
Solo5:       heap >= 0x28a000 < stack < 0x20000000
2024-11-25T11:47:10-00:00: [INFO] [application] hello
2024-11-25T11:47:11-00:00: [INFO] [application] hello
2024-11-25T11:47:12-00:00: [INFO] [application] hello
2024-11-25T11:47:13-00:00: [INFO] [application] hello
Solo5: solo5_exit(0) called
```

Same `unikernel.ml`. Same `config.ml` source. Different `mirage configure`
invocation. The first runs as a Linux process; the second runs as a VM on KVM,
with no Linux guest inside it.

To build the unikernel (source code in `hello` directory) on your own machine: 
- `opam install mirage`, then
- `mirage configure -t unix`, 
- `make depend`, 
- `make`, and 
- `./dist/hello`. 
(To run the Solo5 backends you need KVM on Linux, or one of the Solo5 
alternatives; the `-t unix` loop works anywhere opam does.)
