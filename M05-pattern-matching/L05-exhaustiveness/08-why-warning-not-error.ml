(* 
Warning 8 is a _warning_, not an _error_: the code still compiles and runs. This
is a deliberate choice in OCaml's defaults, and reasonable people disagree about
it.

Arguments for a warning:
- During exploration and prototyping, the programmer often knows the input will
	be limited and a complete match is overkill.
- Sometimes the missing case is "impossible by invariant" and the programmer
	prefers a runtime `Match_failure` to cluttering the code with `assert false`.
- OCaml's defaults favour quick iteration; warnings let you proceed.

Arguments against:
- A `Match_failure` at runtime is a worse user experience than a compile error.
- In production code, the cost of one missed case at runtime greatly exceed the
	cost of writing the catch-all clause.
- The whole point of exhaustiveness is to shift the bug to compile time; tolerating
	it at compile time defeats the purpose.

In practice, every serious OCaml project treats warning 8 as an error. The default
dune toolchain makes this easy:

	(executable
	 (name foo)
	 (flags (:standard -w +a-3-49 -warn-error +a)))

Or workspace-wide:
	
	(env (_ (flags (:standard -w +a-3-49 -warn-error +a))))

The flag `-w +a` *enables* every warning, and the suffix `-3-49` disables
warnings 3 and 49 (about deprecated features and missing `cmi` files in some
cases), which most projects find acceptable to ignore.

Enabling a warning does not stop the build by itself; the separate flag 
`-warn-error +a` is what promotes the enabled warnings to errors. (A shorthand
exists: `-w @a-3-49` both enables and errors in one flag.)
*)
