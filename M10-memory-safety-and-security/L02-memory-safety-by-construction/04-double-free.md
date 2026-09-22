Double-free: ruled out trivially
================================

C's double-free requires the program to call `free` twice on the same block.
OCaml has no `free` to call. The bug class is closed because the operation does
not exist. 

The same observation makes the entire family of manual-memory hazards 
(use-after-free, double-free, forgotten-free, freeing a pointer that was never
allocated) disappear: the GC owns deallocation, and the programmer cannot
participate in it.
