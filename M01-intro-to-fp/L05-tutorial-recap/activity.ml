(* Write a function `bmi` that takes a mass in kilograms and a height in metres,
and returns the body mass index: mass divided by height squared. *)

let bmi mass height = mass /. (height *. height)
(*=> val bmi : float -> float -> float = <fun> *)

let _ = bmi 70.0 1.75
(*=> - : float = 22.8571428571428577 *)