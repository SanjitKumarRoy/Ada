with Ada.Text_IO; use Ada.Text_IO;

procedure For_Loop is
begin
	for I in 1 .. 5 loop
		Put_Line("Iteration: " & Integer'Image(I));
	end loop;
end For_Loop;
