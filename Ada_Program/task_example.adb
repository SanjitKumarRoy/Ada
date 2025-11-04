with Ada.Text_IO; use Ada.Text_IO;
with Ada.Real_Time; use Ada.Real_Time;

procedure Main is
	Initial_Delay : Constant Time_Span := Milliseconds(5000);
	Initial_Start_Time : Time := Clock;

	-- Addition function
	function Add(A, B : integer) return Integer is
		C : Integer;
	begin
		C := A + B;
		delay 0.5;
		return C;
	end Add;

	-- Multiplication function
	function Mul(A, B : integer) return Integer is
		C : Integer;
	begin
		C := A * B;
		delay 1.0;
		return C;
	end Mul;

	-- Task_A
	task Task_A is
	end Task_A;

	task body Task_A is
		Task_Period : Constant Time_Span := Milliseconds(5000);
		Iteration : Integer := 0;
		Next_Arrival, Start_Time, Stop_Time : Time;
		Elapsed_Time, Execution_Time : Time_Span;
		X, Y, Z : Integer;
	
	begin
		-- Initial Start Time
		Initial_Start_Time := Initial_Start_Time + Initial_Delay;
		Next_Arrival := Initial_Start_Time;
		X := 0;
		Y := 0;
		delay until Next_Arrival;
		Put_Line("Task_A: Initial Start Time =" & Time'Image(Initial_Start_Time));

		-- Task start from here
		for I in 0 .. 5 loop
			Start_Time := Clock;
			-- Call a function to execute
			Z := Add(X, Y);
			X := X + 1;
			Y := Y + 1;
			Stop_Time := Clock;
			Execution_Time := Stop_Time - Start_Time;
			Elapsed_Time := Start_Time - Initial_Start_Time;
			Next_Arrival := Next_Arrival + Task_Period;
			Put("Task_A: Iteration =" & Integer'Image(Iteration) & "; Starts at :" & Time'Image(Start_Time));
			Put("; Elapsed Time =" & Duration'Image(To_Duration(Elapsed_Time)));
			Put_Line("; Z =" & Integer'Image(Z));
			Iteration := Iteration + 1;
			delay until Next_Arrival;
		end loop;
	end Task_A;

	-- Task_B
	task Task_B is
	end Task_B;

	task body Task_B is
		Task_Period : Constant Time_Span := Milliseconds(3000);
		Iteration : Integer := 0;
		Next_Arrival, Start_Time, Stop_Time : Time;
		Elapsed_Time, Execution_Time : Time_Span;
		X, Y, Z : Integer;
		
	begin
		-- Initial Start Time
		Initial_Start_Time := Initial_Start_Time + Initial_Delay;
		Next_Arrival := Initial_Start_Time;
		X := 0;
		Y := 0;
		delay until Next_Arrival;
		Put_Line("Task_B: Initial Start Time =" & Time'Image(Initial_Start_Time));

		-- Task start from here
		for I in 0 .. 5 loop
			Start_Time := Clock;
			-- Call a function to execute
			Z := Mul(X, Y);
			X := X + 1;
			Y := Y + 1;
			Stop_Time := Clock;
			Execution_Time := Stop_Time - Start_Time;
			Elapsed_Time := Start_Time - Initial_Start_Time;
			Next_Arrival := Next_Arrival + Task_Period;
			Put("Task_B: Iteration =" & Integer'Image(Iteration) & "; Starts at :" & Time'Image(Start_Time));
			Put("; Elapsed Time =" & Duration'Image(To_Duration(Elapsed_Time)));
			Put_Line("; Z =" & Integer'Image(Z));
			Iteration := Iteration + 1;
			delay until Next_Arrival;
		end loop;
	end Task_B;

begin
	null;
end Main;
