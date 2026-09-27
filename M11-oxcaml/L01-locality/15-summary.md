Summary: locality mode
======================

- Allocation on the __stack__, not just the heap.
- Two modes: `global` (default) and `local`.
    - `global` may be treated as `local`.
    - the reverse is rejected.
    - `local` values may be stack-allocated and must not escape.
- `stack_` allocates here.
    - `exclave_` returns into the caller's region.
- A boxed `float` is a heap value: it does not mode-cross locality.
- `[@zero_alloc]` verifies a function allocates nothing on the heap.
