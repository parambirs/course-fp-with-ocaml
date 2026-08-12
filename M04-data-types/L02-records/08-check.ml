type rgb = { r : int; g : int; b : int }
let red = { r = 255; g = 0; b = 0 }

let _ = { red with g = 128 }
(*=> - : rgb = {r = 255; g = 128; b = 0} *)

(* 
Define a record `circle` with fields `cx : float, cy : float, radius : float`, 
and write a function `circle_area : circle -> float` that returns the area. 
Use `Float.pi`.
*)
type circle = { cx : float; cy : float; radius : float }

let circle_area c = Float.pi *. c.radius *. c.radius
(* OR *)
let circle_area { radius; _ } = Float.pi *. radius *. radius

let _ = circle_area { cx = 0.0; cy = 0.0; radius = 4.0 }
(* - : float = 50.2654824574366899 *)

