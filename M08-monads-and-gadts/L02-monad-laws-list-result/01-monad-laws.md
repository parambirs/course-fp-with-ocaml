Earlier we said a monad is "a type plus `return` and `bind`". That is not quite
the whole story: a _lawful_ monad's `return` and `bind` also satisfy three
equations, the _monad laws_.

# The monad laws

The three laws are the "good behaviour" contract that lets you trust and refactor
monadic code without reasoning about each `let*` from scratch. They are equations
about _observable behaviour_, not just about types.

```
left identity   | bind (return x) f  ===  f x
right identity  | bind m return      ===  m
associativity   | bind (bind m f) g  ===
                  bind m (fun x -> bind (f x) g)
```

- Left and right identity fence `return` in: it can only wrap, do nothing else
- Associativity says nested `bind`s regroup freely
  - A `let*` chain reads as a flat sequence
  - You can refactor a sub-chain into a helper without changing the result
- They hold for every monad in this course (option, list, result, state)
  - OCaml's type system cannot enforce equalities
  - You check them on paper, once per monad

The same three laws read more intuitively in the `let*` notation:

```
left identity    | let* x = return v in f x ===
                   f v
right identity   | let* x = m in return x ===
                   m
associativity    | let* y = (let* x = m in f x) in g y ===
                   let* x = m in let* y = f x in g y
```

- Left identity: wrap `v`, then immediately unwrap it and feed it to `f`; the 
  same as just `f v`
- Right identity: binding only to `return` changes nothing
- Associativity: nested and flat `let*` chains agree

The identity laws say that `return` contributes no computational behaviour of
its own. On the left it may wrap a fresh value before the next step; on the 
right it may wrap the final value; either wrapper can be erased.

Associativity says that only the _order of steps_ matters, not how nested calls
are parenthesised. It does **not** permit swapping `f` and `g`; it permits 
regrouping `m` then `f` then `g`. This is why a three-line `let*` chain can be
split into a helper and later inlined again without changing what it does.
