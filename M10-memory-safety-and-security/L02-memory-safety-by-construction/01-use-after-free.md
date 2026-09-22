Use-after-free: ruled out by the GC
===================================

The C use-after-free pattern was: a program calls `free` on a block, then later
reads or writes through a pointer that still holds the address of that block.

In OCaml the bug class is impossible because the bug _cannot be written down_. 
Two things rule it out, working together.

**No `free` primitive:** OCaml's surface language has no `free`, no `delete`,
no `dispose`. The programmer never tells the runtime "this block is now garbage."
This is the same design choice as Java, C#, Python, Go, and Haskell; in OCaml's
case it has been the design since the language's first release in 1996.

**Garbage collection:** Memory is reclaimed automatically, but only after every
reference to the block has gone out of scope. The GC walks the _roots_ (the 
stack, the registers, global variables) and follows every pointer; any block
that remains unreachable after that walk is dead and can be reclaimed. 

```ocaml
let buf = Bytes.create 64 in
Bytes.set buf 0 'h';
(* there is no free(buf) you can write *)
print_char (Bytes.get buf 0)
```

The GC reclaims based on _reachability_, not _liveness_. A pointer can remain
reachable long after the program will never use it again; the GC will not collect
the block until the pointer itself becomes unreachable. This is a _space leak_:
the program uses more memory than it needs. The term is deliberately distinct
from C's _memory leak_. In C, leaked memory has become unreachable without being
freed, and can never be reclaimed; the GC rules that failure out entirely. In a
space leak the memory is still reachable, and is reclaimed the moment the last
reference is dropped. A space leak is a performance bug, not a memory-safety
bug. 

A tuple makes the gap concrete. Bind a pair of lists, then use only the first
component from then on:
```ocaml
let pair = ([ 1; 2; 3 ], [4; 5; 6 ])
let first = fst pair

(* from here on, only [first] is ever used *)
let _ = List.length first (* = 3 *)
```

The program never touches the second list again, so it is not _live_. But it
stays _reachable_ through `pair` for as long as `pair` is in scope, so the GC
keeps it. Reachability over-approximates liveness.

"OCaml has no use-after-free" does not mean "OCaml has perfect memory hygiene".
It means the specific UB pattern of UAF, and the security consequences that
follow from it, are eliminated.
