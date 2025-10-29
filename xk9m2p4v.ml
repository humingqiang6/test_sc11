(* 随机命名的OCaml数学函数模块 *)
module MathFunctions = struct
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
  
  (* 求平方根 *)
  let sqrt x =
    if x < 0.0 then failwith "Square root of negative number"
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

(* 常用数学常量 *)
let pi = 3.141592653589793238
let e = 2.718281828459045235

(* 三角函数 *)
let sin x = 
  let rec factorial n =
    if n <= 1 then 1
    else n * factorial (n - 1)
  in
  let rec sin_helper x n sign acc =
    let term = sign *. (x ** float_of_int n) /. float_of_int (factorial n) in
    if abs_float term < 1e-10 then acc
    else sin_helper x (n + 2) (-sign) (acc +. term)
  in
  sin_helper x 1 1 0.0

let cos x = 
  let rec factorial n =
    if n <= 1 then 1
    else n * factorial (n - 1)
  in
  let rec cos_helper x n sign acc =
    let term = sign *. (x ** float_of_int n) /. float_of_int (factorial n) in
    if abs_float term < 1e-10 then acc
    else cos_helper x (n + 2) (-sign) (acc +. term)
  in
  cos_helper x 0 1 0.0

(* 对数函数 *)
let ln x =
  if x <= 0.0 then failwith "Logarithm of non-positive number"
  else
    let x = ref x in
    let n = ref 0 in
    while !x > 2.0 do
      x := !x /. 2.0;
      incr n
    done;
    let x' = !x in
    let t = (x' -. 1.0) /. (x' +. 1.0) in
    let t_sq = t *. t in
    let rec ln_helper acc k =
      let term = 1.0 /. (2.0 *. float_of_int k +. 1.0) *. (t ** (2.0 *. float_of_int k +. 1.0)) in
      if abs_float term < 1e-10 then acc
      else ln_helper (acc +. term) (k + 1)
    in
    2.0 *. ln_helper t 0 +. float_of_int (!n) *. 0.693147180559945309