module Opt = struct
  let return x = Some x

  let bind opt f =
    match opt with None -> None | Some x -> f x

  let ( let* ) = bind
end

(* 
A `user` may have no `city`, a `city` may have no `address`, and an `address`
may have no `zip`. To get a user's zip we must descend through all three options.

This is the pattern other languages bake into syntax as _optional chaining_
(`a?.b?.c in Swift, Kotlin, or C#; `&.` in Ruby); in OCaml it is just `let*` over
`option`:
*)

open Opt

type address = { zip : string option }
(* more fields in real life *)
type city = { address : address option }
type user = { name : string; city : city option }

let user_zip u =
  let* city = u.city in       (* user may have no city *)
  let* addr = city.address in (* city may have no address *)
  let* zip = addr.zip in      (* address may have no zip *)
  Some (String.uppercase_ascii zip)
(*=> val user_zip : user -> string option = <fun> *)

(* 
Any `None` on the way down short-circuits the whole lookup.
*)
let u1 =
  {
    name = "Asha";
    city = Some { address = Some { zip = Some "ec1a 1bb" } };
  }

let u2 =
  {
    name = "Ravi";
    city = Some { address = Some { zip = None } };
  }

let u3 = { name = "Meera"; city = Some { address = None } }
let u4 = { name = "Dev"; city = None }

let _ = user_zip u1
(*=> - : string option = Some "EC1A 1BB" *)

let _ = user_zip u2   (* address present, zip missing *)
(*=> - : string option = None *)

let _ = user_zip u3   (* no address at all *)
(*=> - : string option = None *)

let _ = user_zip u4   (* no city at all *)
(*=> - : string option = None *)

(* 
This is where `let*` beats a single `match`: because each step depends on the
previous one's value, you cannot lift the checks into one flat match.
*)
