Step 5: what shrinking does to operation sequences
==================================================

When the property fails on a long sequence, the shrinker:

1. Tries dropping a single command. Re-runs both interpreters on the shorter
  sequence. Does the divergence still happen? If yes, the smaller sequence is
  the new witness; recurse.

2. If dropping any single command makes the divergence go away, the shrinker
  tries dropping pairs, then halves.

3. Eventually the shrinker arrives at a minimum-length sequence that still
  triggers the bug. For most queue bugs, this is 2-4 commands.

4. Once the length is minimal, the shrinker tries to simplify the arguments
  inside each command (integers toward zero). `Enqueue 7` shrinks to `Enqueue 0`
  if the smaller version still triggers the bug.

