-- Ada package specification for mathematical operations
package Math_Operations is

   -- Function to calculate the sum of two numbers
   function Add(A, B : Float) return Float;
   
   -- Function to calculate the difference of two numbers
   function Subtract(A, B : Float) return Float;
   
   -- Function to calculate the product of two numbers
   function Multiply(A, B : Float) return Float;
   
   -- Function to calculate the division of two numbers
   function Divide(A, B : Float) return Float;
   
   -- Function to calculate the power of a number
   function Power(Base, Exponent : Float) return Float;
   
   -- Function to calculate the square root of a number
   function Square_Root(Value : Float) return Float;
   
   -- Function to calculate the absolute value
   function Absolute_Value(Value : Float) return Float;

end Math_Operations;

-- Ada package body for mathematical operations
package body Math_Operations is

   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Exp    : Integer := Integer(Exponent);
   begin
      -- Simple implementation for integer exponents
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent > 0.0 then
         for I in 1 .. Exp loop
            Result := Result * Base;
         end loop;
      else
         -- For negative exponents
         for I in 1 .. abs(Exp) loop
            Result := Result * Base;
         end loop;
         Result := 1.0 / Result;
      end if;
      return Result;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X      : Float := Value;
      Temp   : Float;
      Tolerance : constant Float := 0.00001;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         Temp := X;
         X := 0.5 * (X + Value / X);  -- Newton's method
         exit when abs(X - Temp) < Tolerance;
      end loop;
      
      return X;
   end Square_Root;
   
   function Absolute_Value(Value : Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;

end Math_Operations;