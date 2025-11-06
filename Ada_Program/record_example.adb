with Ada.Text_IO; use Ada.Text_IO;

procedure Record_Example is
	type Person is record
		Name : String(1 .. 5);
		Age	: Integer;
		Height : Float;
	end record;

	-- Declare a variable of type person
	Someone : Person;

begin
	-- Assign values to each field in the record
	Someone.Name := "Alice";
	Someone.Age := 30;
	Someone.Height := 5.7;

	-- Output the values of the fields
	Put_Line("Name: " & Someone.Name);
	Put_Line("Age: " & Integer'Image(Someone.Age));
	Put_Line("Height: " & Float'Image(Someone.Height));
end Record_Example;
