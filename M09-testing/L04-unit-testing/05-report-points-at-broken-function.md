When a function breaks, the report points at it
===============================================

Example failure report in case `push` was refactored into a no-op:

```
let push _ _ = ()        (* DELIBERATELY BROKEN *)
```

```
E.
==============================================================================
Error: stack:0:LIFO order.
  ...
  Empty
------------------------------------------------------------------------------
Ran: 2 tests in: 0.00 seconds.
FAILED: Cases: 2  Tried: 2  Errors: 1  Failures: 0  Skip: 0  Todo: 0
```

`E.` reads left to right: the first case errored, the second (`.`) passed.

OUnit2 marks an unexpected exception `E` and a failed comparison `F`; either
way the case is red, and the report _names_ it (`stack:0:LIFO order`).
