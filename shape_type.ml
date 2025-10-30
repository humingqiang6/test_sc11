(* Definición de un tipo algebraico en OCaml para representar formas *)
type shape =
  | Circle of float  (* Círculo con radio *)
  | Rectangle of float * float  (* Rectángulo con ancho y alto *)
  | Triangle of float * float * float  (* Triángulo con tres lados *)
  | Square of float  (* Cuadrado con lado *)