(* 
Negative properties: preconditions

Sometimes a property only holds for _some_ inputs, not all. For example, "the
head of a list equals its first element" is true only for non-empty lists. 
QCheck supports this with _preconditions_ via `QCheck.assume`.
*)
let test_hd_first =
  QCheck.Test.make ~name:"hd returns first element"
    QCheck.(list int)
    (fun xs ->
      QCheck.assume (xs <> []);
      List.hd xs = List.nth xs 0)

let _ =
  QCheck_runner.run_tests ~colors:false [ test_hd_first ]

(* 
When the generated input fails the precondition, QCheck _skips_ that input and
generates another. The case still counts as checked but does not exercise the
property. If too many inputs fail the precondition (because the generator
produces them rarely), QCheck gives up and warns you. That is your signal to
write a _custom_ generator that produces only inputs in the precondition's
range, rather than rejecting most of what the default generator makes.
*)
