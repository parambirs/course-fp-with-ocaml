(* 
Problem 3: a mutable bank account
---------------------------------

Using the record type

    type account = { mutable balance : int }

write two functions:

    deposit  : account -> int -> unit
    withdraw : account -> int -> bool

`deposit acc n` adds `n` to the balance. `withdraw acc n` subtracts `n` _only if_ 
the account has at least `n`; it returns `true` if the withdrawal happened and 
`false` (leaving the balance untouched) if there were insufficient funds.
*)
type account = { mutable balance : int }

let deposit acc n = 
  acc.balance <- acc.balance + n

let withdraw acc n = 
  acc.balance >= n && (acc.balance <- acc.balance - n; true)


(* reference solution *)
let deposit acc n = acc.balance <- acc.balance + n

let withdraw acc n =
  if n <= acc.balance then begin
    acc.balance <- acc.balance - n;
    true
  end
  else false
