package body Math_Ops is
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Abs_Base : constant Integer := abs Base;
   begin
      for I in 1 .. Exponent loop
         Result := Result * Abs_Base;
      end loop;
      
      if Base < 0 and Exponent mod 2 = 1 then
         Result := -Result;
      end if;
      
      return Result;
   end Power;

   function Factorial(N : Natural) return Integer is
      Result : Integer := 1;
   begin
      for I in 2 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;
end Math_Ops;