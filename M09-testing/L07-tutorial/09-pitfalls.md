Common pitfalls
===============

1. Properties that hold of the bug: The antisymmetric `Sub` property satisfies
  the buggy implementation; an anchored property does not. Anchor when you can.

2. float equality in properties: `nan <> nan`, `0.1 +. 0.2 <> 0.3`. Use approximate
  comparison (`abs_float (a -. b) < eps`) when working with floats, or restrict
  the generator to integers when you do not want to think about it.

3. Generators that produce mostly trivial inputs: A generator that almost always
  returns `Num 0.0` will not exercise much. Use `QCheck.oneof` to balance leaves
  and internal nodes.

4. Missing edge cases in the manual suite: Unit tests are still the place for
  _specific known behaviours_. If the spec says "the empty list returns 0", a 
  unit test that checks exactly that is more honest than a property which sort-of
  implies it.

5. Trusting the suite to be exhaustive: Even when OUnit2 and QCheck agree, you 
  have _not_ proved the function correct. 