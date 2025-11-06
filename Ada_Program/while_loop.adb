with Ada.Text_IO; use Ada.Text_IO;

procedure While_Loop is
	Counter : Integer := 1;

begin
	while Counter <= 5 loop
		Put_Line("Counter: " & Integer'Image(Counter));
		Counter := Counter + 1;
	end loop;
end While_Loop;
