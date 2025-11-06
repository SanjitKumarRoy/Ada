with Ada.Text_IO; use Ada.Text_IO;

procedure Lift is
	Choice : Integer := 2;
	
begin
	case Choice is
		when 1 =>
			Put_Line("Move to 1st floor");
		when 2 =>
			Put_Line("Move to 2nd floor");
		when others =>
			Put_Line("Move to ground floor");
		end case;
end Lift;
