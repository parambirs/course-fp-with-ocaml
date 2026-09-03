|                    'a list     'a array          
----------------------------------------------------
Indexed access        O(n)      O(1)
Cons/prepend          O(1)      not direct
Append/extend         O(n)      not direct
Immutable             yes       no
Length fixed          no        yes
Sharing tails         yes       no
Equational reasoning  yes       no for mutated cells

The standard trade-off is between O(1) random access (arrays) and O(1) 
prepending plus immutability (lists). 

If your computation walks the data front to back, building up a result as it
goes, a list is usually the more natural shape.

If your computation needs to _jump_ to arbitrary positions, an array is the 
right tool.

---

Neither structure is good for "dynamically growing with fast indexed access".
For that, OCaml 5.2 introduced `Dynarray`, a resizable array akin to C++'s
`std::vector` or Java's `ArrayList`; for byte-string building, there is `Buffer`.
