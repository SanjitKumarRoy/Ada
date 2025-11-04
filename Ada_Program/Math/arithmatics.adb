package body Math.Arithmatics is
	function Add(A : Integer; B : Integer) return Integer is
		C : Integer;

	begin
		C = A + B;
		return C;
	end Add;
end Arithmatics;
