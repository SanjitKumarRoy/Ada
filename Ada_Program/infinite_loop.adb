with Ada.Text_IO; use Ada.Text_IO;

procedure Infinite_Loop is
	Counter : Integer := 0;

begin
	loop
		Put_Line("Counter: " & Integer'Image(Counter));
		Counter := Counter + 1;
		exit when Counter = 5;
	end loop;
end Infinite_Loop;
