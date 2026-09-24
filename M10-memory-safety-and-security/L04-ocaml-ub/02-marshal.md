`Marshal`: serialisation without type checks
============================================

`Marshal` serialises any OCaml value to bytes and back. The deserialise signature:

```ocaml
val Marshal.from_string : string -> int -> 'a
```

It returns a value of type `'a`, where `'a` is whatever the caller writes down,
and the runtime _does not check_ that the bytes actually encode that type. This
is structurally the same as `Obj.magic`.

```ocaml
let bytes = Marshal.to_string [1; 2; 3] []
let s : string = Marshal.from_string bytes 0
(* s : string, but the bytes encode [1; 2; 3]. Any use misbehaves. The format
  carries no type tag the reader checks. *)
```

Version skew is the practical hazard
------------------------------------

The clean failure (reading `int list` bytes as `string`) is easy to avoid. The
hazard that bites in production is _version skew_: a producer and consumer of
marshalled values are deployed separately, the producer's type definition evolves
(a field added, a constructor reordered), and the consumer reads the new bytes
at the old offsets. The result looks like the consumer's type but is garbage,
and crashes on access. 

This is why production OCaml uses `Marshal` only within a single release of one 
binary (a value may be written at one point and read back at another, but both 
sides share the exact same type definitions), and tagged formats (JSON via 
`yojson` or `jsont`, or a binary format with an explicit version field) at any
boundary that crosses a release.

When to use, when not
---------------------

Use case                                Marshal?  Alternative
--------                                --------  -----------
Cache within one release of one binary  Yes       (nothing simpler)
Database, persisted across upgrades     No        yojson, jsont
Network between independent programs    No        JSON, Protobuf
Long-term storage                       No        tagged format with a version

Tagged formats turn a version mismatch into a parse error, not a crash.
