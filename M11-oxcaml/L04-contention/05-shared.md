The middle mode: `shared`
=========================

- `shared` is the read-only-share mode.
- Mutable field on `shared`: read __yes__, write __no__.
- The use case: many domains read the same mutable state, with writers excluded
  for the duration.
- Without `shared`, you would have to choose between `uncontended` (only one 
  domain) and `contended` (no reads).

A practical example: domains holding a read lock on a shared cache each see it
at `shared`; the lock keeps writers out while any reader is in.
