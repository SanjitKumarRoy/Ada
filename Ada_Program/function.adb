with Ada.Text_IO; use Ada.Text_IO;

procedure Main is
	X : Integer := 7;
	Y : Integer := 5;
	Z : Integer;

	function Add(A, B : Integer) return Integer is 
		C : Integer;
	begin
		C := A + B;
		return C;
	end Add;
		
begin
	Z := Add(7, 5);
	Put_Line("Sum =" & Integer'Image(Z));
end Main;
