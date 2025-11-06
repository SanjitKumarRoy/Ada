with Ada.Text_IO; use Ada.Text_IO;

procedure Main is
	-- Local variables of outer procedure Main
	X : Integer := 5;
	Y : Integer := 7;

	-- Inner Procedure Add
	procedure Add(A : in Integer; B : in Integer) is
		C : Integer;
	begin
		C := A + B;
		Put_Line("Sum =" & Integer'Image(C));
	end Add;

begin
	Add(X, Y);
end Main;
