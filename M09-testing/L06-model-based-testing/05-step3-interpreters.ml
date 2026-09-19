type command = Enqueue of int | Dequeue | Size

(* 
Step 3: two interpreters

The interpreters apply a single command to a piece of state and return an
`observation`, which captures whatever operation makes visible.
*)

type observation =
  | OUnit
  | OInt of int
  | ODeq of int option
(* 
The observations are exactly the parts of each call's result that are publicly
visible. `Enqueue` returns `unit`, so its observation is `OUnit`; `Dequeue`
returns an `int option`, observed as `ODeq`; `Size` returns an `int`, observed
as `OInt`.

Why an `observation` type? Because the property has to compare the _observable_
output of each call. 
*)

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
