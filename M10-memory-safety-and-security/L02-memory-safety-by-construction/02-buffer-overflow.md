Buffer overflow: ruled out by bounds checking
=============================================

The C buffer-overflow pattern was: a program writes or reads beyond the end of
an allocated buffer. The write may corrupt adjacent memory; the read may leak
adjacent memory (the Heartbleed case). 

OCaml rules this class out by making every access to an indexed structure go
through a bounds check. The standard-library functions `Array.get`, `Array.set`,
`String.get`, `Bytes.get`, `Bytes.set` all take an index, compare it against
the structure's length, and raise `Invalid_argument` if the index is out of
range. There is no unchecked alternative in the safe fragment. The indexing
syntax `a.(i)`, `s.[i]`, and `b.{i}` all desugar to these checked accessors.
There is no Heartbleed-shaped leak because there is no point in time at which
the runtime is willing to read bytes outside the allocated region.

```ocaml
let xs = [| 10; 20; 30 |]

let _ = xs.(99)
(*=> Exception: Invalid_argument "index out of bounds". *)

let _ = xs.(-1);;
(*=> Exception: Invalid_argument "index out of bounds". *)

let _ = xs.(1);;
(*=> - : int = 20 *)
```

The bounds-checking cost is a comparison and a branch on each access. The 
expectation might be that this dominates; in practice it does not. Modern CPUs
predict in-bounds branches with near-perfect accuracy (the cost is around half a
cycle in steady state), and the compiler can sometimes eliminate the check
entirely when it can prove the index is in range. The remaining cost is a small
percentage in most workloads.
