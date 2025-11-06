with Ada.Text_IO; use Ada.Text_IO;
with Arithmatics;

procedure Main is
	X : Integer := 7;
	Y : Integer := 4;
	Z : Integer;

begin
	Z := Arithmatics.Add(X, Y);
	Put_Line("Addition of" & Integer'Image(X) & " and" & Integer'Image(Y) & " =" & Integer'Image(Z));
	Z := Arithmatics.Mul(X, Y);
	Put_Line("Multiplication of" & Integer'Image(X) & " and" & Integer'Image(Y) & " =" & Integer'Image(Z));
end Main;
