When does this scale?
=====================

Model-based testing scales to any data structure with a clean interface. Some
examples:

__Hash tables__ Reference: an association list `(key * value) list`. Test: open
addressing, chaining, resizing.

__Stacks__ Reference: a `list` (head = top). Test: any stack implementation (
array-backed, linked, persistent).

__Priority queues__ Reference: a sorted list. Test: heap, pairing heap, leftist
heap.

__Maps and sets__ Reference: an association list or a sorted list. Test: AVL
tree, red-black tree, hash table, B-tree.

__LRU caches__ Reference: a list plus a counter for recency. Test: a doubly-
linked list + hash table implementation.

__Persistent data structures__ Reference: a list of all versions. Test: a
persistent vector, finger tree, zipper.

In every case the pattern is the same: the reference is the simplest possible
thing that satisfies the interface, the implementation under test is the
optimised version, and the property checks that they agree on every sequence of
operations.
