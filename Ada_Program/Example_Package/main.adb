-- main.adb
with Ada.Text_IO; use Ada.Text_IO;
with Arithmatics;  
with Arithmatics.Arit;

procedure Main is
   A : Integer := 20;
   B : Integer := 10;
   Result : Integer;

begin
   Result := Arithmatics.Add(A, B);
   Put_Line("The sum of " & Integer'Image(A) & " and " & Integer'Image(B) & " is " & Integer'Image(Result));
   Result := Arithmatics.Mul(A, B);
   Put_Line("The multiplication of " & Integer'Image(A) & " and " & Integer'Image(B) & " is " & Integer'Image(Result));

   Result := Arithmatics.Arit.Sub(A, B);
   Put_Line("The difference of " & Integer'Image(A) & " and " & Integer'Image(B) & " is " & Integer'Image(Result));

end Main;

