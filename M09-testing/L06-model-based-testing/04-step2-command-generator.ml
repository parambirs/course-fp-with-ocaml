type command = Enqueue of int | Dequeue | Size

let command_to_string = function
  | Enqueue x -> Printf.sprintf "Enqueue %d" x
  | Dequeue -> "Dequeue"
  | Size -> "Size"

(* 
Step 2: a generator for `command list`
*)

let command_gen : command QCheck.Gen.t =
  let open QCheck.Gen in
  oneof
    [
      map (fun x -> Enqueue x) (int_range 0 9);
      return Dequeue;
      return Size;
    ]

let command_shrink (c : command) : command QCheck.Iter.t =
  match c with
  | Enqueue x ->
      QCheck.Iter.map
        (fun x' -> Enqueue x')
        (QCheck.Shrink.int x)
  | Dequeue | Size -> QCheck.Iter.empty

let command_list_gen : command list QCheck.arbitrary =
  QCheck.make
    ~print:(fun cs ->
      "["
      ^ String.concat "; " (List.map command_to_string cs)
      ^ "]")
    ~shrink:(QCheck.Shrink.list ~shrink:command_shrink)
    (QCheck.Gen.list_size
        (QCheck.Gen.int_range 0 30)
        command_gen)

(* 
`Gen.oneof` picks one of the listed generators uniformly; 
`Gen.map` builds an `Enqueue` around a random small int;
`Gen.return` always produces exactly its argument (the same `return` idea as in
  the monads module).
`QCheck.make` wraps the generator into an `arbitrary`; `~print` attaches our
pretty-printer so failure messages show readable command lists.
*)

(* 
The `~shrink` argument is a custom shrinker. For built-in types, `QCheck.(list int)`
comes with a shrinker; for a custom type, `QCheck.make` cannot guess one.

A shrinker maps a failing value to a stream (`QCheck.Iter.t`) of smaller
candidates to try in its place. 

We attach `Shrink.list`, which drops commands from the list, and give it a 
per-command shrinker. `Shrink.int` walks an `Enqueue`'s argument toward zero 
(`Iter.map` wraps each shrunk int back into the constructor). 

`Dequeue` and `Size` carry nothing to shrink (`Iter.empty`).
*)

(* 
Some observations on the generator:

The enqueued values are small (0 to 9). For a queue, the _values_ never steer
control flow, so they only need to be readable in counterexamples; single digits
are perfect. (For a _keyed_ structure, a map or a hash table, the analogous
choice is the most important one in the harness: a small key space forces
operations to collide on the same keys, which is where keyed bugs live.)

The command mix is uniform. `oneof` picks each constructor with equal probability,
so `Dequeue` fires about as often as `Enqueue`: the queue repeatedly drains to
empty (exercising the refill) and `Dequeue`-on-empty happens regularly too.

The list length is bounded. `list_size (int_range 0 30)` caps sequences at 30
commands: long enough for several fill-and-drain cycles, short enough that each
test is fast and the shrinker has manageable work.
*)
