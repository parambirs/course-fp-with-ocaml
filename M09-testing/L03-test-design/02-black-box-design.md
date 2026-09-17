Black-box design: boundaries and typical inputs
===============================================

Black-box testing reads only the contract. Choose inputs from the 
__specification alone__; the implementation stays invisible.

1. __Read the spec__, clause by clause
2. __Find the regions__ each clause implies
    - the partitions, and the boundaries between them.
3. __Pick the cases__: one typical input per region, plus the boundary cases.

Boundary cases (also called corner or edge cases) are where bugs concentrate, 
because they are where the implementer's mental picture was fuzziest: the empty 
list, the single element, the value exactly at threshold, the input that makes 
the answer zero.

Here is a worked example. Specification:
```ocaml
(** [longest_streak xs] is the length of the longest run of
    equal adjacent elements of [xs]. It is [0] for the empty
    list. Example: [longest_streak [4; 4; 7] = 2]. *)
val longest_streak : int list -> int
```

Reading the spec, not any code, here is a black-box case list:

Region                  Input         Expected
------                  -----         --------
empty (spec says!)      []            0
one element             [5]           1
all distinct            [1; 2; 3]     1
all equal               [7; 7; 7]     3
run at the start        [5; 5; 1; 2]  2
run at the end          [1; 2; 5; 5]  2
tied runs               [3; 3; 8; 8]  2
equal but not adjacent  [4; 1; 4; 1]  1

Every row earns its place by being _behaviourally different_ from the others.
