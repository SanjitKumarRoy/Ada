## 1. Introduction to Ada
### Key Characteristics:
- **Strong Typing:** Ada has a highly rigorous type system, which reduces errors by enforcing strict type compatibility.
- **Concurrency Support:** With its tasking model, Ada natively supports concurrent execution, making it a good choice for real-time applications.
- **Readability and Maintainability:** Ada’s syntax emphasizes clarity, making it suitable for large-scale, mission-critical applications.
- **Safety-Critical Applications:** Ada has various features for building high-integrity systems, such as type ranges, exception handling, and contract-based programming.

## 2. Basic Program Structure

Every Ada program consists of __procedures__ and __packages__. Here's a simple example that outputs "Hello, World!":
```bash
with Ada.Text_IO; use Ada.Text_IO;

procedure Hello_World is
begin
   Put_Line("Hello, World!");
end Hello_World;
```
Explanation:

    with Ada.Text_IO: Includes the Ada.Text_IO library, which provides input and output functions.
    use Ada.Text_IO: Simplifies usage by allowing direct calls to Put_Line instead of Ada.Text_IO.Put_Line.
    Procedure: Procedures are the main building blocks of Ada programs.

3. Basic Data Types

Ada has a wide range of built-in types:

    Integer: Whole numbers (e.g., Integer, Long_Integer)
    Float: Real numbers (e.g., Float, Long_Float)
    Character: Single characters (e.g., Character)
    Boolean: Boolean values (True or False)

Example of Declaring Variables:

ada

with Ada.Text_IO; use Ada.Text_IO;

procedure Data_Types is
   A : Integer := 10;
   B : Float := 20.5;
   C : Character := 'C';
   D : Boolean := True;
begin
   Put_Line("Integer A = " & Integer'Image(A));
   Put_Line("Float B = " & Float'Image(B));
   Put_Line("Character C = " & C);
   Put_Line("Boolean D = " & Boolean'Image(D));
end Data_Types;

Explanation:

    Integer'Image: Converts Integer to String for printing.
    String Concatenation: Uses & to concatenate strings.

4. Control Structures
If Statements

ada

with Ada.Text_IO; use Ada.Text_IO;

procedure If_Statement is
   A : Integer := 10;
begin
   if A > 5 then
      Put_Line("A is greater than 5");
   elsif A = 5 then
      Put_Line("A is equal to 5");
   else
      Put_Line("A is less than 5");
   end if;
end If_Statement;

Case Statements

ada

with Ada.Text_IO; use Ada.Text_IO;

procedure Case_Statement is
   Grade : Character := 'B';
begin
   case Grade is
      when 'A' => Put_Line("Excellent!");
      when 'B' => Put_Line("Good!");
      when 'C' => Put_Line("Satisfactory");
      when 'D' => Put_Line("Needs Improvement");
      when others => Put_Line("Invalid Grade");
   end case;
end Case_Statement;

Loops

Ada has several types of loops: for and while.
For Loop

ada

with Ada.Text_IO; use Ada.Text_IO;

procedure For_Loop is
begin
   for I in 1 .. 5 loop
      Put_Line("Value of I = " & Integer'Image(I));
   end loop;
end For_Loop;

While Loop

ada

with Ada.Text_IO; use Ada.Text_IO;

procedure While_Loop is
   I : Integer := 1;
begin
   while I <= 5 loop
      Put_Line("Value of I = " & Integer'Image(I));
      I := I + 1;
   end loop;
end While_Loop;

5. Procedures and Functions

Procedures and functions allow modular design and code reuse.
Procedure Example

ada

with Ada.Text_IO; use Ada.Text_IO;

procedure Greet(Name : String) is
begin
   Put_Line("Hello, " & Name);
end Greet;

Function Example

ada

with Ada.Text_IO; use Ada.Text_IO;

function Square(X : Integer) return Integer is
begin
   return X * X;
end Square;

procedure Function_Example is
begin
   Put_Line("Square of 5 is " & Integer'Image(Square(5)));
end Function_Example;

6. Packages

Ada supports modularity through packages.
Defining a Package

math_operations.ads:

ada

package Math_Operations is
   function Add(A, B : Integer) return Integer;
end Math_Operations;

math_operations.adb:

ada

package body Math_Operations is
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
end Math_Operations;

Using a Package

ada

with Ada.Text_IO; use Ada.Text_IO;
with Math_Operations;

procedure Package_Example is
   Result : Integer;
begin
   Result := Math_Operations.Add(10, 5);
   Put_Line("10 + 5 = " & Integer'Image(Result));
end Package_Example;

7. Concurrency (Tasking)

Ada provides tasks for concurrent programming.
Simple Task Example

ada

with Ada.Text_IO; use Ada.Text_IO;

procedure Task_Example is
   task Task1 is
      entry Start;
   end Task1;

   task body Task1 is
   begin
      accept Start;
      Put_Line("Task 1 Started");
   end Task1;

   task Task2 is
      entry Start;
   end Task2;

   task body Task2 is
   begin
      accept Start;
      Put_Line("Task 2 Started");
   end Task2;

begin
   Task1.Start;
   Task2.Start;
end Task_Example;

8. Exception Handling

Ada’s exception handling system is robust, helping manage errors gracefully.
Example

ada

with Ada.Text_IO; use Ada.Text_IO;

procedure Exception_Example is
   Value : Integer := 10;
begin
   begin
      Put_Line("Attempting to divide by zero...");
      Value := Value / 0;
   exception
      when Constraint_Error =>
         Put_Line("Caught a Constraint_Error.");
      when others =>
         Put_Line("Caught some other exception.");
   end;
end Exception_Example;

9. Object-Oriented Programming

Ada’s OOP is based on tagged types and type extension.
Defining a Tagged Type

animals.ads:

ada

package Animals is
   type Animal is tagged
      record
         Name : String (1 .. 10);
      end record;

   procedure Speak(A : Animal);

end Animals;

animals.adb:

ada

package body Animals is
   procedure Speak(A : Animal) is
   begin
      Put_Line(A.Name & " makes a sound.");
   end Speak;
end Animals;

Using the Tagged Type

ada

with Animals;
with Ada.Text_IO; use Ada.Text_IO;

procedure OOP_Example is
   Cat : Animals.Animal := (Name => "Cat");
begin
   Animals.Speak(Cat);
end OOP_Example;

10. Generics

Generics allow defining procedures, functions, or types that can operate on different types.
Generic Example

generic_package.ads:

ada

generic
   type Item_Type is private;
package Generic_Stack is
   procedure Push(Item : in Item_Type);
   procedure Pop(Item : out Item_Type);
end Generic_Stack;

Instantiating the Generic Package

ada

with Generic_Stack;
procedure Use_Generic is
   package Integer_Stack is new Generic_Stack(Item_Type => Integer);
   X : Integer;
begin
   Integer_Stack.Push(10);
   Integer_Stack.Pop(X);
end Use_Generic;

11. Contract-Based Programming

Ada 2012 introduced contract-based programming with preconditions and postconditions.
Example with Preconditions and Postconditions

ada

with Ada.Text_IO; use Ada.Text_IO;

procedure Contracts_Example is

   function Divide(X, Y : Integer) return Integer
      with Pre => Y /= 0,
           Post => Divide'Result * Y = X is
   begin
      return X / Y;
   end Divide;

begin
   Put_Line("10 / 2 = " & Integer'Image(Divide(10, 2)));
end Contracts_Example;

12. Conclusion

Ada is a powerful language, especially for critical applications. This tutorial has introduced core concepts and essential features, with examples for practice.