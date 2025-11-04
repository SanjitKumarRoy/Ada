package body Pack.Multiplication is
	function Mul(A, B : Integer) return Integer is
		C : Integer;
	begin
		C := A * B;
		Put_Line("Result = " & Integer'Image(C));
	
		return C;
	end Mul;
end Pack.Multiplication;
