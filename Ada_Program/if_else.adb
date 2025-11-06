with Ada.Text_IO; use Ada.Text_IO;

procedure Check_Number is
	Number : Integer := -5;

begin
	if Number > 0 then
		Put_Line("The number is positive.");
	elsif Number < 0 then
		Put_Line("The number is negative.");
	else
		Put_Line("The number is zero.");
	end if;
end Check_Number;
