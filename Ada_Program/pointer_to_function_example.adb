with Ada.Text_IO; use Ada.Text_IO;

procedure Pointer_To_Function_Example is
   -- Step 1: Define the function's type (function pointer type)
   type Function_Access is access function (A, B : Integer) return Integer;

   -- Step 2: Define the actual function that matches the signature
   function Add (A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   -- Step 3: Declare a variable of type Function_Access
   fp : Function_Access;

begin
   -- Step 4: Assign the Add function to fp
   fp := Add'Access;

   -- Step 5: Call the function using the pointer and display the result
   declare
      Result : Integer := fp.all(5, 10);
   begin
      Put_Line("Result of Add(5, 10): " & Integer'Image(Result));
   end;
end Pointer_To_Function_Example;

