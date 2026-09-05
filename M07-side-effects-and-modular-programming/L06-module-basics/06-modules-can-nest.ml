(* 
Modules can contain sub-modules. The dot notation extends to any depth for
_module_ paths.
*)
module Geometry = struct
  module Point = struct
    type t = { x : float; y : float }

    let origin = { x = 0.0; y = 0.0 }
    let make x y = { x; y }
  end

  module Vector = struct
    type t = { dx : float; dy : float }

    let zero = { dx = 0.0; dy = 0.0 }
  end
end

let p = Geometry.Point.make 3.0 4.0
(*=> val p : Geometry.Point.t = {Geometry.Point.x = 3.; y = 4.} *)

let _ = p.x
(*=> - : float = 3. *)

(* 
In a real project, each `.ml` file is automatically a module named after the
file: `point.ml` defines `Point`, `vector.ml` defines `Vector`. These are
_top-level_ modules, so you write `Point.t`, not `Geometry.Point.t`.

A `geometry/` directory does *not*, on its own, give you `Geometry.Point`: the
core language has no notion of directories.

Getting a `Geometry.Point` namespace at project scale is the job of the build
system. Dune, for instance, can _wrap_ a library so its files become submodules
of a single module named after the library (a library `geometry` exposes
`Geometry.Point`, `Geometry.Vector`). That is a build-time convenience layered
on top of the language, not part of the module system itself.

The inline `module Point = struct ... end` nesting above is how you build the
tree _within_ a single file.
*)
