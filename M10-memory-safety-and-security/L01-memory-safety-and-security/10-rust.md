Rust as a different answer
==========================

OCaml is not the only language that rules out the four bugs by construction.
_Rust_ does it without a garbage collector, using a _borrow checker_: a static
analysis in the type system that tracks ownership and borrowing. Each value has
one owner; you may borrow it immutably many times or mutably once, not both;
when the owner goes out of scope, the value is freed. This is a compile-time
discipline with no runtime machinery, but the cost moves to the programmer, who
must structure the program so ownership is statically expressible. Cyclic or
shared structures need extra machinery (`Rc`, `RefCell`, `Arc`, `Mutex`).

The trade-off in one line: OCaml has a small constant runtime overhead and no
proof obligation on the programmer; Rust has no runtime overhead and a proof
obligation the borrow checker must accept. 
