(* 
The two queue implementations:
*)
type queue = {
  mutable front : int list; (* next to leave, oldest first *)
  mutable back : int list;  (* arrivals, newest first *)
}

let create () = { front = []; back = [] }
let enqueue q x = q.back <- x :: q.back

let dequeue q =
  match q.front with
  | x :: rest ->
      q.front <- rest;
      Some x
  | [] -> (
      match List.rev q.back with
      | [] -> None
      | x :: rest ->
          q.front <- rest;
          (* q.back <- [];   (* comment this out to see qcheck find this bug *) *)
          Some x)

let size q = List.length q.front + List.length q.back

type model = 
  int list ref  (* head of the list = front of the queue *)

let m_create () : model = ref []

let m_enqueue q x = q := !q @ [ x ]

let m_dequeue q =
  match !q with
  | [] -> None
  | x :: rest -> 
      q := rest;
      Some x

let m_size q = List.length !q

(* 
The PBT:
*)
type command = 
  | Enqueue of int 
  | Dequeue 
  | Size

let command_to_string = function
  | Enqueue x -> Printf.sprintf "Enqueue %d" x
  | Dequeue -> "Dequeue"
  | Size -> "Size"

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

let command_gen : command QCheck.Gen.t =
  let open QCheck.Gen in
  oneof
    [
      map (fun x -> Enqueue x) (int_range 0 9);
      return Dequeue;
      return Size;
    ]

let command_shrink (c : command) : command QCheck.Iter.t =
  match c with
  | Enqueue x ->
      QCheck.Iter.map
        (fun x' -> Enqueue x')
        (QCheck.Shrink.int x)
  | Dequeue | Size -> QCheck.Iter.empty

let command_list_gen : command list QCheck.arbitrary =
  QCheck.make
    ~print:(fun cs ->
      "["
      ^ String.concat "; " (List.map command_to_string cs)
      ^ "]")
    ~shrink:(QCheck.Shrink.list ~shrink:command_shrink)
    (QCheck.Gen.list_size
        (QCheck.Gen.int_range 0 30)
        command_gen)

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
Running this after commenting out `q.back <- []` in the dequeue implementation
results in Qcheck detecting the bug:

    --- Failure --------------------------------------------------------------------

    Test queue matches reference failed (9 shrink steps):

    [Enqueue 0; Dequeue; Dequeue]
*)

(*
Different runs can result in different sequences that find the bug:

    --- Failure --------------------------------------------------------------------

    Test queue matches reference failed (6 shrink steps):

    [Enqueue 0; Dequeue; Size]
*)

