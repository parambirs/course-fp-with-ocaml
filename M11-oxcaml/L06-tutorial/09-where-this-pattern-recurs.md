Where this pattern recurs
=========================

__Database connections.__ A pooled connection is borrowed, used, returned:
`with_connection pool use`. The bracket returns the connection to the pool; 
locality keeps the callback from keeping a copy.

__Cryptographic keys.__ Key material is loaned to a signing callback and zeroed
by the bracket afterwards; a retained reference would defeat the zeroing.

__Mapped memory.__ A `mmap`'d region must be `munmap`'d exactly once; 
`with_mapped` owns both ends, and the region's pointer must not survive the
unmap.

__Iterators over external state.__ A cursor into a database or a directory walk
holds OS resources; the bracket frees them when the walk ends, and the locality
stops the cursor from being used after.

The pattern recurs because the underlying _protocol_ recurs: acquire, lend,
release. The bracket is the shape of "lend".

