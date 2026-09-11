# Why is this useful?

- __Make illegal states unrepresentable__: Crashes become type errors.
- __Compose typed DSLs__: Embedded languages inherit host typing.

For a real language (a SQL query builder, a financial calculation engine, an 
embedded scripting language), the difference is large: bugs that would otherwise
hide in branches your tests never exercise become impossible to write.

- __Carry compile-time metadata__: "List known non-empty", "value known positive".

## Cost

The cost is real too. GADTs require more annotations, more locally-abstract-type
declarations, and more thought. Pattern matching can occasionally need explicit
type assertions to help the compiler refine correctly. The error messages, when
GADT inference fails, are harder to read than ordinary type errors. Most OCaml
code does not need GADTs and is better off without them; the code that _does_
need them needs them in a serious way.

- Type-level reasoning is heavier.
- Some patterns need locally abstract types or explicit constraints.

# When to reach for GADTs

Use a GADT when:
- You are building an embedded language with multiple value types.
- You want some construction to be a compile-time error.
- You need polymorphic recursion that ordinary variants cannot express.

Avoid them when:
- A regular variant plus `option`/`result` is enough
- The complexity exceeds the safety gain

Rare in everyday code; heavy use in interpreters, query builders, library cores.