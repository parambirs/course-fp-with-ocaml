# When _not_ to use an hlist

A plain `list`, a record, or a tuple is usually what you want.

- For a list of items of one type: ordinary `list`
- For a fixed small tuple: a plain tuple or record
- For a long sequence of _mixed_ types you need to recurse over: hlist is the
  right tool
- If you find yourself reaching for hlists for "convenience", you probably want
  a record with named fields instead.

Hlists are a power tool. Reach for them when you have a real problem (database
row types, format strings, typed-DSL argument lists) and not just to be clever.
