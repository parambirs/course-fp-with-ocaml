Tutorial: a resource-management API
===================================

This tutorial puts the resource axes to work in one production-shaped API: a
**bracketed** file-handle module, where the library opens the file, hands your
callback a handle that _cannot leave the callback_, and guarantees the close,
even when your code raises.

The design problem
------------------

We want a file-handle module that delivers four guarantees:
1. __Open and close are always paired.__ Every successful open is followed by
  exactly one close, on every path, including the paths where the client's
  code raises an exception.
2. __No handle escape.__ The handle cannot outlive its file: no stashing it in a
  global `ref`, no returning it, no capturing it in a closure that runs later.
3. __No double close.__
4. __No use after close.__

Guarantee                     Delivered by
---------                     ------------
Open and close always paired  the bracket
No handle escape              locality (`@ local`)
No double close               unwritable: `close` is not exposed
No use after close            unwritable, for the same reason

The key design move is: __do not expose `open` and `close` at all__. If the 
client can never call `close`, the client can never call it twice, never use
the handle after it, and never forget it. The library brackets the resource;
the client only ever sees the middle.
