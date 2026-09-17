Glass-box design: cover the code's paths
========================================

Glass-box testing reads the implementation and asks: which inputs would make
execution flow down each _path_ through the code?

1. __Read the code__.
2. __Enumerate the paths__:  every `if` branch, every `match` arm, base and
  recursive cases, every raise point.
3. __Pick one input per path__.
  - A set that runs every path is _path-complete_.

For example, `max3`:
```ocaml
let max3 x y z =
  if x > y then if x > z then x else z
  else if y > z then y
  else z
```

Two nested `if`s; four ways through:
- `x > y`, `x > z`: returns `x`
- `x > y`, `x <= z`: returns the first `z`
- `x <= y`, `y > z`: returns `y`
- `x <= y`, `y <= z`: returns the second `z`

Before writing fresh inputs, the path list can give us a way to _audit_ the 
suite we already have (from `L01`-`05-testing-demo.ml`):

test  path taken
----  ---- -----
max3 1 2 3            x <= y, y <= z
max3 3 2 1            x > y, x > z
max3 2 3 1            x <= y, y > z
max3 5 5 5            x <= y, y <= z
max3 (-1) (-2) (-3)   x > y, x > z

- Five varied-looking tests, but only **three** of the four paths. 
- The path `x > y, x <= z`, never runs. 
    - Whatever expression sits in that `else` position, the suite cannot see it.
