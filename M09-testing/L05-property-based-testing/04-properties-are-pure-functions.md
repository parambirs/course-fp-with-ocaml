Properties are pure functions
=============================

Notice that the property `fun xs -> rev (rev xs) = xs` is a _pure_ OCaml 
function (`'a -> bool`). QCheck does not need any special syntax; it just calls 
the function 1000 times on 1000 different inputs.

This is the reason that property-based testing fits so neatly into functional
programming. In an imperative language, properties have to navigate state: you
set up the world, you run the function, you compare _the world before and after_.

Better still: in a pure language, the property _literally is the spec_. The
OCaml expression `rev (rev xs) = xs` is the same mathematical statement a
textbook would write.
