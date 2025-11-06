with Ada.Text_IO; use Ada.Text_IO;

procedure Array_Example is
	type Int_Array is array (1 .. 4) of Integer;
	My_Arr : Int_Array := (6, 7, 8, 9);

begin
	for I in My_Arr'Range loop
		Put("Index " & Integer'Image(I));
		Put_Line(" Element" & Integer'Image(My_Arr(I)));
	end loop;
end Array_Example;
