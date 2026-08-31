(* 
`;` sequences two unit-types expressions: `e1; e2` evaluates `e1` (which must be
`unit`), then `e2`, and returns `e2`'s value.

With refs, `;` becomes the everyday tool for threading several updates in a row:
*)
let r = ref 0

let () =
  r := 1;
  r := 2;
  r := 3

(* 
There is no syntactic limit on the chain: `e1; e2; e3; e4` evaluates each in order
and returns the last.

Every expression except the last must produce `unit`, or the compiler warns you
that you are throwing a value away; wrap the offender in `ignore` if the discard
is intentional.
*)
