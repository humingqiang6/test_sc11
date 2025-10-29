(* OCaml模块，封装各种数学函数 *)
module MathOps = struct
  (* 基本算术运算 *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero" 
    else x / y
  
  (* 幂运算 *)
  let power base exp =
    let rec pow acc n =
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp
  
  (* 求平方根 - 使用牛顿法 *)
  let sqrt x =
    if x < 0 then failwith "Square root of negative number"
    else
      let rec helper guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 0.000001 then new_guess
        else helper new_guess
      in
      if x = 0.0 then 0.0 else helper 1.0
  
  (* 绝对值 *)
  let abs x = if x < 0 then -x else x
  
  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  
  (* 阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n
  
  (* 求模运算 *)
  let modulo x y = 
    if y = 0 then failwith "Modulo by zero"
    else x mod y
  
  (* 判断是否为质数 *)
  let is_prime n =
    let rec check_divisor divisor =
      if divisor * divisor > n then true
      else if n mod divisor = 0 then false
      else check_divisor (divisor + 1)
    in
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else check_divisor 3
end

(* 一些辅助函数，可以直接使用 *)
let pi = 3.141592653589793238
let e = 2.718281828459045235

(* 三角函数 - 使用近似值实现 *)
let sin x =
  let rec sin_iter x term n sum =
    if abs_float term < 1e-10 then sum
    else
      let new_term = -1.0 *. term *. x *. x /. float_of_int (n * (n-1)) in
      sin_iter x new_term (n+2) (sum +. new_term)
  in
  sin_iter (x -. floor(x /. (2.0 *. pi)) *. 2.0 *. pi) x 2 x

let cos x = sin (pi /. 2.0 -. x)

(* 对数函数 - 自然对数，使用泰勒级数近似 *)
let ln x =
  if x <= 0.0 then failwith "Logarithm of non-positive number"
  else
    let rec ln_iter y sum =
      let t = (y -. 1.0) /. (y +. 1.0) in
      let t_sq = t *. t in
      let term = t /. 1.0 in
      if abs_float term < 1e-10 then sum
      else
        let rec power acc i =
          if i <= 0 then acc
          else power (acc *. t_sq) (i - 1)
        in
        let next_term = power t (2 * 1 + 1) /. float_of_int (2 * 1 + 1) in
        ln_iter ((y *. y -. 1.0) /. (2.0 *. y) +. 1.0) (sum +. next_term)
    in
    if x = 1.0 then 0.0
    else if x > 0.8 && x < 1.2 then
      let y = (x -. 1.0) /. (x +. 1.0) in
      2.0 *. y +. (2.0 *. y *. y *. y) /. 3.0
    else
      let n = ref 0 in
      let x' = ref x in
      while !x' > 2.0 do
        x' := !x' /. 2.0;
        incr n
      done;
      ln_iter !x' 0.0 +. float_of_int !n *. 0.693147180559945309