with Ada.Text_IO; use Ada.Text_IO;
with Pack.Multiplication;
-- with Ada.Integer_IO; use Ada.Integer_IO;


procedure Main is
	Result_Integer : Integer;
	Result_Float : Float;

--	function Mul(A, B : Integer) return Integer;

	function Add(A, B : Integer) return Integer is 
		C : Integer;
	begin
		C := A + B;
		Put_Line("Result = " & Integer'Image(C));

		C := C + Pack.Multiplication.Mul(A, B);
		return C;
	end Add;


--	function Mul(A, B : Integer) return Integer is 
--		C : Integer;
--	begin
--		C := A * B;
--		Put_Line("Result = " & Integer'Image(C));
--
--		return C;
--	end Mul;
--
----	procedure Add(A, B, C : in Integer; D : out Integer) is
----	begin
----		D := A + B + C;
----		Put_Line("Result = " & Integer'Image(D));
----	end Add;
----
----	procedure Add(A, B, C : in Float; D : out Float) is
----	begin
----		D := A + B + C;
----		Put_Line("Result = " & Float'Image(D));
----	end Add;
		
begin
	Result_Integer := Add(7, 5);
--	Add(7, 5, 3, Result_Integer);
--	Add(7.1, 5.1, 3.1, Result_Float);
	Put_Line("Result = " & Integer'Image(Result_Integer));
end Main;
