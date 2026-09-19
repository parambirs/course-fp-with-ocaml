let rev xs =
  let rec go acc = function
    | [] -> acc
    | x :: rest -> go (x :: acc) rest
  in
  go [] xs

  let () =
    assert (rev [] = []);
    assert (rev [ 1 ] = [ 1 ]);
    assert (rev [ 1; 2 ] = [ 2; 1 ]);
    assert (rev [ 1; 2; 3 ] = [ 3; 2; 1 ]);
    print_endline "rev tests passed"

(* 
QCheck PBTs:
*)

let test_rev_involutive =
  QCheck.Test.make ~name:"rev is involutive" ~count:1000
    QCheck.(list int)
    (fun xs -> rev (rev xs) = xs)

(* let () =
  QCheck_runner.run_tests_main [test_rev_involutive] *)

(* deliberately failing test: *)
let test_all_sorted =
  QCheck.Test.make ~name:"every list is already sorted"
    ~count:1000
    QCheck.(list int)
    (fun xs -> xs = List.sort compare xs)

(* let () =
  QCheck_runner.run_tests_main [ test_all_sorted ] *)

(* Preconditions *)
let test_hd_first =
  QCheck.Test.make ~name:"hd returns first element"
    QCheck.(list int)
    (fun xs ->
      QCheck.assume (xs <> []);
      List.hd xs = List.nth xs 0)

let _ =
  QCheck_runner.run_tests_main [ test_hd_first ]
