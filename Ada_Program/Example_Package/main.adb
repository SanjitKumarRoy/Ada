-- main.adb
with Ada.Text_IO; use Ada.Text_IO;
with Arithmatics;  

procedure Main is
   X : Integer := 20;
   Y : Integer := 10;
   Z : Integer;

begin
   Z := Arithmatics.Add(X, Y);
   Put_Line("The sum of" & Integer'Image(X) & " and" & Integer'Image(Y) & " =" & Integer'Image(Z));
   Z := Arithmatics.Mul(X, Y);
   Put_Line("The multiplication of" & Integer'Image(X) & " and" & Integer'Image(Y) & " =" & Integer'Image(Z));
end Main;

