The production pattern: where `unique` fits
===========================================

One axis did not appear in our API: __uniqueness__. It is not an accident:
inside a single bracket, the library owns the resource and the callback merely
borrows it, so `local` and `once` carry the whole design. Uniqueness is 
required when _ownership itself must travel_: between brackets, across data
structures, from one part of the program to another.

Here is a signature from the `capsule` library that ships with the OxCaml
toochain, lightly abridged:

```ocaml
val with_password
  :  'k Key.t @ unique
  -> f:('k Password.t @ local -> 'a) @ local once
  -> 'a * 'k Key.t @ unique
```

- the __bracket__: `with_password ... ~f` lends a capability and takes it back;
- the __`local`__ capability: the `Password.t` exists only inside the callback,
  exactly like our handle;
- the __`once`__ callback: the bracket runs `f` at most once;
- and __`unique` ownership that travels:__ the `Key.t` is the long-lived
  ownership of the protected state. It arrives `unique`, and the bracket hands
  it back in the result.

The library's documentation says it in one line: the uniqueness of the key
"guarantees that only one thread can access the capsule at a time". 
