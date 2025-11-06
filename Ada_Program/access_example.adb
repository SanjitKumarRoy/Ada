with Ada.Text_IO; use Ada.Text_IO;
with Ada.Unchecked_Deallocation;

procedure Pointer_Example is
	type Integer_Access is access Integer;
	Ptr : Integer_Access; -- A pointer to an Integer

	-- Instantiate Unchecked_Deallocation for Integer_Access
	procedure Free is new Ada.Unchecked_Deallocation(Integer, Integer_Access);

begin
	-- Allocate memory for an integer and assign a value
	Ptr := new Integer;
	Ptr.all := 42;
	
	-- Access and display the value
	Put_Line("Value pointed to by Ptr: " & Integer'Image(Ptr.all));

	-- Deallocate memory to prevent memory leaks
	Free(Ptr);
end Pointer_Example;
