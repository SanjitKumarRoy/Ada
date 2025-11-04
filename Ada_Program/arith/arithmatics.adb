package body Arithmatics is
	function Add(A : Integer; B : Integer) return Integer is
		C : Integer;

	begin
		C := A + B;
		return C;
	end Add;
	
	function Mul(A : Integer; B : Integer) return Integer is
		C : Integer;

	begin
		C := A * B;
		return C;
	end Mul;
end Arithmatics;
