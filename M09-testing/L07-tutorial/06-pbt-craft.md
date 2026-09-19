The PBT craft
=============

- If a property is _invariant under the bug's transformation_, the property will
  not catch the bug.
    - this is why `Sub (a, b) = -(Sub (b, a))` did not catch the bug
- The strongest properties are _anchored_: pin to an external reference (`-.`,
  `( + )`, `List.length`, ...).
    - the model-based lecture's reference idea, in miniature.
- Ask: "what bug would this property catch?" If "none specific", the property
  is too weak.
    - The PBT lecture called those _tautological_; the swapped-operand bug shows
      a property can also be tautological _relative to a particular bug_ while
      looking substantive.
