with Ada.Text_IO; use Ada.Text_IO;
-- with Ada.Integer_IO; use Ada.Integer_IO;

procedure Main is
	procedure Add(A, B : in Integer; C : out Integer) is
	begin
		C := A + B;
		Put_Line("Result = " & Integer'Image(C));
	end Add;
	Result_Integer : Integer;
	Result_Float : Float;

	procedure Add(A, B, C : in Integer; D : out Integer) is
	begin
		D := A + B + C;
		Put_Line("Result = " & Integer'Image(D));
	end Add;

	procedure Add(A, B, C : in Float; D : out Float) is
	begin
		D := A + B + C;
		Put_Line("Result = " & Float'Image(D));
	end Add;
		
begin
	Add(7, 5, Result_Integer);
	Add(7, 5, 3, Result_Integer);
	Add(7.1, 5.1, 3.1, Result_Float);
end Main;
