(* 
Problem 8: a model-based property for a counter

Here is a tiny stateful `Counter` and a command type describing the operations 
a client can perform:
*)
module Counter = struct
  type t = int ref

  let create () = ref 0
  let incr c = c := !c + 1
  let add c n = c := !c + n
  let get c = !c
end

type cmd = Incr | Add of int

type 'a counter_ops = {
  create : unit -> 'a;
  incr : 'a -> unit;
  add : 'a -> int -> unit;
  get : 'a -> int;
}

let counter_ops =
  {
    create = Counter.create;
    incr = Counter.incr;
    add = Counter.add;
    get = Counter.get;
  }

(* 
Write a model-based property `prop_counter : 'a counter_ops -> cmd list -> bool`. 
Run the command list against a real `Counter` and, in parallel, against a 
_reference model_ (a plain `int ref` you maintain yourself), then check that the 
supplied `ops.get` agrees with the model at the end.

Implement `prop_counter ops cmds`. Use `ops.create`, `ops.incr`, `ops.add`, and 
`ops.get` to exercise the supplied counter, comparing its final value with your 
model. The checker also supplies faulty counter operations.
*)
(* 'a counter_ops -> cmd list -> bool *)
let prop_counter ops cmds = 
  let real = ops.create () in
  let model = ref 0 in
  ops.get real = !model
  && List.for_all
       (function
         | Incr ->
             ops.incr real;
             model := !model + 1;
             ops.get real = !model
         | Add n ->
             ops.add real n;
             model := !model + n;
             ops.get real = !model)
       cmds

(* reference solution *)
let prop_counter ops cmds =
  let c = ops.create () in
  let model = ref 0 in
  let step cmd =
    match cmd with
    | Incr ->
        ops.incr c;
        model := !model + 1
    | Add n ->
        ops.add c n;
        model := !model + n
  in
  List.iter step cmds;
  ops.get c = !model
