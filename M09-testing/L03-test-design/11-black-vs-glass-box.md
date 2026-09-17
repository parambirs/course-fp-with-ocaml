Black-box vs glass-box
======================

-                       Black-box                    Glass-box
-                       ---------                    ---------
Reads                   the spec                      the implementation
Finds                   spec holes, wrong behaviour   unexercised code
Survives a rewrite?     yes                           no (paths change)
Can precede the code?   yes                           no
Blind spot              unreached code                wrong code, fully reached

- Write black-box cases first; they outlive the implementation.
- Then glass-box (coverage report) to find what they missed.
