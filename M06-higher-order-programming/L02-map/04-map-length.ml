(*
`map` does not change the length. 

`List.map f xs` has the **same length** as `xs`. Always. One input element
produces exactly one output element. 

`map` is for "transform each element in place". When you want something else:
- Drop elements: `List.filter`
- Drop *and* transform: `List.filter_map`
- Totally different shape: `List.fold_left`
*)
