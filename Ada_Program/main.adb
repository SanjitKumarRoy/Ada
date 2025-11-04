with Ada.Text_IO; use Ada.Text_IO;
with Arithmatics;

procedure Main is
	A : Integer := 7;
	B : Integer := 4;
	Result : Integer;

begin
	Result := Arithmatics.Add(A, B);
	Put_Line("Addition of" & Integer'Image(A) & " and" & Integer'Image(B) & " =" & Integer'Image(Result));
	Result := Arithmatics.Mul(A, B);
	Put_Line("Multiplication of" & Integer'Image(A) & " and" & Integer'Image(B) & " =" & Integer'Image(Result));
end Main;
