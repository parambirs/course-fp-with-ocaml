The honest boundary
===================

The four arguments hold for the _safe fragment_: the surface language and its
standard library, excluding `Obj`, `Marshal` with the wrong type, and FFI.

Step outside and the guarantees weaken. The unsafe operations are deliberately
named (`Obj.magic` has "magic" in the name; `Marshal.from_string` takes a type
the runtime does not check; FFI requires the keyword `external`), so a code
review can ban them outside specifically-audited modules.
