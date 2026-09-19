let is_sorted xs =
  let rec go = function
    | [] | [ _ ] -> true
    | a :: b :: rest -> a <= b && go (b :: rest)
  in
  go xs

let rec merge xs ys =
  match (xs, ys) with
  | [], l | l, [] -> l
  | x :: xs', y :: ys' ->
      if x <= y then x :: merge xs' ys
      else y :: merge xs ys'

let rec bad_sort = function
  | [] -> []
  (* missing case: | [x] -> [x] *)
  | xs ->
      let n = List.length xs / 2 in
      let left = List.filteri (fun i _ -> i < n) xs in
      let right = List.filteri (fun i _ -> i >= n) xs in
      merge (bad_sort left) (bad_sort right)

let test_bad_sort_sorted =
  QCheck.Test.make ~name:"bad_sort produces a sorted list"
    QCheck.(list int)
    (fun xs -> is_sorted (bad_sort xs))

let () =
  QCheck_runner.run_tests_main
    [ test_bad_sort_sorted ]      
