(* 
Write a QCheck property that captures: _concatenating the empty list to any list 
yields the original list_. Use `QCheck.(list int)` and the name `"empty is right 
identity for @"`.
*)
let test_concat_empty_right append =
  QCheck.Test.make ~name:"empty is right identity for @"
    QCheck.(list int)
    (fun xs -> append xs [] = xs)
