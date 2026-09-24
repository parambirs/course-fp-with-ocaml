(* 
Open and close, by hand
=======================

A file descriptor is opened and closed _explicitly_. `open_in path` hands you
an `in_channel`; you read from it; you call `close_in ic` yourself when you are
done. The compiler does not track the channel's lifetime. It _trusts you_ to do
three things: call `close` on every path out of the function (including the 
paths where an exception is raised), call it _exactly once_, and _never_ use the
channel after closing it. 

- Miss the first and you leak the descriptor
- Break the second and you double-close
- Break the third and you read from a closed handle.

These are memory leak, double-free, and use-after-free again, now for a resource
the GC does not manage.
*)

let ic = open_in "03-ffi.md" in
let line = input_line ic in   (* if this raises, close_in never runs *)
close_in ic                   (* and you call this yourself, exactly once *)
