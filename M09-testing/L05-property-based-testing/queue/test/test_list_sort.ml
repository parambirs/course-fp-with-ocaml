let is_sorted xs =
  let rec go = function
    | [] | [ _ ] -> true
    | a :: b :: rest -> a <= b && go (b :: rest)
  in
  go xs

let same_elements xs ys =
  let count x l = List.length (List.filter ((=) x) l) in
  List.length xs = List.length ys
  && List.for_all (fun x -> count x xs = count x ys) xs

let test_sort_sorted =
  QCheck.Test.make ~name:"sort produces a sorted list"
    QCheck.(list int)
    (fun xs -> is_sorted (List.sort compare xs))

let test_sort_permutation =
  QCheck.Test.make ~name:"sort preserves the multiset"
    QCheck.(list_small int)
    (fun xs -> same_elements (List.sort compare xs) xs)

let test_sort_length =
  QCheck.Test.make ~name:"sort preserves length"
    QCheck.(list int)
    (fun xs -> List.length (List.sort compare xs) = List.length xs)

let () =
  QCheck_runner.run_tests_main
    [
      test_sort_sorted;
      test_sort_permutation;
      test_sort_length;
    ]
