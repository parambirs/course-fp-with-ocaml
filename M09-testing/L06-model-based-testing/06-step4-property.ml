type command = Enqueue of int | Dequeue | Size

type observation =
  | OUnit
  | OInt of int
  | ODeq of int option

let run_real q = function
  | Enqueue x ->
      enqueue q x;
      OUnit
  | Dequeue -> ODeq (dequeue q)
  | Size -> OInt (size q)

let run_ref q = function
  | Enqueue x ->
      m_enqueue q x;
      OUnit
  | Dequeue -> ODeq (m_dequeue q)
  | Size -> OInt (m_size q)

(* 
Step 4: the property

- Create both a real queue and a reference queue, fresh.
- Walk the command list. At each step, apply the same command to both. Compute
  their observations.
- The step _passes_ if the observations are equal. The step _fails_ if they differ.
- The property is `true` iff _every_ step passes.
*)
let test_q_matches_ref =
  QCheck.Test.make ~name:"queue matches reference"
    ~count:1000 command_list_gen (fun cs ->
      let real = create () in
      let model = m_create () in
      List.for_all
        (fun c ->
          let o_real = run_real real c in
          let o_model = run_ref model c in
          o_real = o_model)
        cs)

let () =
  QCheck_runner.run_tests_main [ test_q_matches_ref ]

(* 
If the queue is correct, both implementations produce the same observation for
every command, the equality holds for every step, and the test passes.

If the queue has a bug, some operation eventually produces a different observation
than the reference, the equality fails, the step returns `false`, and 
`List.for_all` short-circuits to `false`. The property fails and QCheck reports
the operation sequence as a counterexample.
*)
