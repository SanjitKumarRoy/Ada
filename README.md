# Ada Programming Tutorial on Ubuntu

Welcome to the **Ada Programming Language** tutorial!  
This guide will walk you through setting up Ada on **Ubuntu**, writing your first program, compiling it, and understanding the basics of the language.

---
<!-- 
## Table of Contents

1. [What is Ada?](#-what-is-ada)
2. [Installing Ada on Ubuntu](#-installing-ada-on-ubuntu)
3. [Creating Your First Ada Program](#-creating-your-first-ada-program)
4. [Compiling and Running Ada Code](#-compiling-and-running-ada-code)
5. [Understanding Ada Syntax](#-understanding-ada-syntax)
6. [Working with Packages and Procedures](#-working-with-packages-and-procedures)
7. [Resources & References](#-resources--references)

--- -->

## 1. What is Ada?

**Ada** is a **strongly typed**, **statically compiled**, and **high-level** programming language originally developed for safety-critical systems like aviation, defense, and transportation.

It is designed for:
- High reliability
- Readability and maintainability
- Real-time and concurrent programming
- Large-scale software engineering

---

## 2. Installing Ada on Ubuntu

Ubuntu includes an Ada compiler in the GNU Compiler Collection (GCC).

### Step 1: Update your system
```bash
sudo apt update && sudo apt upgrade -y
```
### Step 2: Install the Ada compiler (GNAT)
```
sudo apt install gnat -y
```
### Step 3: Verify installation
```
gnat --version
```
Expected output:
```
GNAT 13.2.0 (or similar)
```
You're now ready to write Ada programs!

---

## 3. Creating Your First Ada Program
Let's write a simple Hello, World program.
### Step 1: Create a new file
```
mkdir ~/ada_projects
cd ~/ada_projects
vim hello.adb
```
### Step 2: Add the following code in `hello.adb`
```
with Ada.Text_IO;

procedure Hello is
begin
	-- Print "Hello World!" on the display
	Ada.Text_IO.Put_Line("Hello World!");
end Hello;
```
### Step 3: Compiling and Running Ada Code
Compile the program
```
gnatmake hello.adb
```
This will generate:<br>
- `hello` --> the executable file<br>
- `hello.o` --> object file<br>
- `hello.ali` --> Ada library info file

Run the program
```
./hello
```
Expected output:
```
Hello, World!
```

---

## 4. `with` & `use` clauses in Ada 
`hello.adb`

```
with Ada.Text_IO; use Ada.Text_IO;

procedure Hello is
begin
	-- Print "Hello World!" on the display
	Put_Line("Hello World!");
end Hello;
```
- In the `hello.adb` program we use `with` clause to inport a package or unit.
It is like `#include` in `C` and `C++` with little differences.

- The `use` clause makes the content of a package directly visible.
It is like `namespace` in `C++`.
Now we call the `Put_Line` without the prefix `Ada.Text_IO`.

---

## 5. `procedure` vs `function` in Ada
**Syntax of a `procedure`:**
```
procedure Procedure_Name (Parameter_List) is
   -- Local variable declariations
begin
   -- Statements and actions
end Procedure_Name;
```
**Example:**
`procedure.adb`
```
ith Ada.Text_IO; use Ada.Text_IO;

procedure Main is
	-- Local variables of outer procedure Main
	X : Integer := 5;
	Y : Integer := 7;

	-- Inner Procedure Add
	procedure Add(A : in Integer; B : in Integer) is
		C : Integer;
	begin
		C := A + B;
		Put_Line("Sum =" & Integer'Image(C));
	end Add;

begin
	Add(X, Y);
end Main;
```
- A `procedure` is like a function without any return value.
   - Say a function in `C` or `C++` whith return type `void`.
- The key words
   - `in` represent input parameters wich is `read only` within the procedure.
   - `out` represent output parameters which can be modified by the procedure and use it to return a result.
   - `in out` represents prameters where procedure can do both read and write operations.
- Inner procedure `Add` can access variables from the outer procedure `Main`, but not vice versa.

**Syntax of a `function`:**
```
function Function_Name (Parameter_List) return Return_Type is
   -- Local variable declariations
   
begin
   -- Statements and actions
end Function_Name;
```
**Example:**
`function.adb`
```
with Ada.Text_IO; use Ada.Text_IO;

procedure Main is
	X : Integer := 7;
	Y : Integer := 5;
	Z : Integer;

	function Add(A, B : Integer) return Integer is 
		C : Integer;
	begin
		C := A + B;
		return C;
	end Add;
		
begin
	Z := Add(7, 5);
	Put_Line("Sum =" & Integer'Image(Z));
end Main;
```
- In Ada, we can not ignore the return value from a function.
- So, we must store the return value in a local variable, even if it is not needed.

## 6. `package` in Ada
Create a directory `Example_Package`
```
cd Example_Package
```
```
├── main.adb
└── Math
    ├── arithmatics.adb
    └── arithmatics.ads
```

**1. Create** `./main.adb`
```
-- main.adb

with Ada.Text_IO; use Ada.Text_IO;
with Arithmatics;  

procedure Main is
   X : Integer := 20;
   Y : Integer := 10;
   Z : Integer;

begin
   Z := Arithmatics.Add(X, Y);
   Put_Line("The sum of" & Integer'Image(X) & " and" & Integer'Image(Y) & " =" & Integer'Image(Z));
   Z := Arithmatics.Mul(X, Y);
   Put_Line("The multiplication of" & Integer'Image(X) & " and" & Integer'Image(Y) & " =" & Integer'Image(Z));
end Main;
```

**2. Create** `./Math/arithmatics.ads`
```
-- arithmatics.ads
package Arithmatics is
   -- Function to add two integers
   function Add(A : Integer; B : Integer) return Integer;
   -- Function to multiply two integers
   function Mul(A : Integer; B : Integer) return Integer;
end Arithmatics;
```
**3. Create** `./Math/arithmatics.adb`
```
-- arithmatics.adb
package body Arithmatics is

   function Add(A : Integer; B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Mul(A : Integer; B : Integer) return Integer is
   begin
      return A * B;
   end Mul;

end Arithmatics;
```
**4. Compile**
```
gnatmake -I./Math main.adb
```
**5. Run**
```
./main
```

**Description about `package`:**
- Files names are the same as the package name.
   - **Example:** Package name is `Arithmetic`, and file names are `arithmetic.ads` and `arithmetic.adb`.
- The specification file of the package `Arithmetic` is `arithmetic.ads`.
   - The `.ads` file defines the types, constants, variables, and subprograms (`functions` and `procedures`) that are accessible from outside of the package or module.
- The file `arithmetic.adb` is the body of the package `Arithmetic`.
   - The `.adb` file contains the actual implementation of the procedures, functions, and other subprograms declared in the `.ads` file.
- Directory & package name can be different.
   - Directory: `./Math`
   - Package: `Arithmetic`

---

## 7. `if-else` in Ada
**Syntax of `if-else`**
```
if <Condition> then
   -- Code to execute if Condition is True
elsif <Another_Condition> then
   -- Code to execute if Another_Condition is True
else
   -- Code to execute if none of the above conditions are True
end if;
```
**Example:**
`if_else.adb`
```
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
```

## 8. `case` statement in Ada
**Syntax of `case`:**
```
case <Choice> is
   when Option1 =>
      -- Code to execute if Choice matches Option1
   when Option2 | Option3 =>
      -- Code to execute if Choice matches Option2 or Option3
   when others =>
      -- Code to execute if choice doesn’t match any Options
end case;
```

**Example:**
`case_statement.adb`
``` 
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
```

---

## 9. Loop in Ada
There are three types of loop in Ada.

|Loop Type|Syntax|Use Case|
|---|---|---|
|Infinite Loop|`loop ... end loop;`|When the number of iterations is unknown|
|While Loop|`while condition loop ... end loop;`|When you loop based on a condition|
|For Loop|`for I in Range loop ... end loop;`|When the number of iterations is known|

---
**Example:**
`infinite_loop.adb`
```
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
```

**Example:**
`while_loop.adb`
```
with Ada.Text_IO; use Ada.Text_IO;

procedure While_Loop is
	Counter : Integer := 1;

begin
	while Counter <= 5 loop
		Put_Line("Counter: " & Integer'Image(Counter));
		Counter := Counter + 1;
	end loop;
end While_Loop;
```

**Example:**
`for_loop.adb`
```
with Ada.Text_IO; use Ada.Text_IO;

procedure For_Loop is
begin
	for I in 1 .. 5 loop
		Put_Line("Iteration: " & Integer'Image(I));
	end loop;
end For_Loop;
```

## 10. Variable Types in Ada
|Type|Purpose|Example|
|---|---|---|
|Integer|Whole numbers|`Count : Integer := 10;`|
|Float|Real numbers with precision|`Measurement : Float := 3.14;`|
|Fixed-Point|Fixed precision|`type Currency is delta 0.01 range -1000.0 .. 1000.0;`|
|Enumeration|Custom set of values|`type Day is (Mon, Tue, Wed);`|
|Boolean|Logical values|`Flag : Boolean := True;`|
|Character|Single characters|`Letter : Character := 'A';`|
|Array|Collection of elements|`type Int_Array is array (1 .. 5) of Integer;`|
|Record|Collection of named fields of different types|`type Person is record Name : String (1 .. 10); Age : Integer; end record;`|
|Access (Pointer)|References to dynamic memory|`type Int_Ptr is access Integer;`|
|Protected|Synchronized, shared data access|`protected type Safe_Counter is ...`|
|Task|Concurrency (parallel tasks)|`task type Worker is ...`|

---

## 11. `type` in Ada
We can define our own data types.
- `type Integer is range -(2 ** 31) .. + (2 ** 31 - 1);`

Two types of overflow checks:
- **Machine-level overflow:** when the result of an operation exceeds the maximum value (or is less than the minimum value) that can be represented in the storage reserved for an object of the type.
- **Type-level overflow:** when the result of an operation is outside the range defined for the type It is checked at specific boundaries, like assignment.

**Example (Machine-level overflow):**
`overflow_1.adb`
```
procedure Main is
	A : Integer := Integer'Last;
	B : Integer;

begin
	B := A + 1;
end Main;
```

**Example (Type-level overflow):**
`overflow_2.adb`
```
with Ada.Text_IO; use Ada.Text_IO;

procedure Main is
	type My_Int is range 1 .. 20;
	A : My_Int := 12;
	B : My_Int := 15;
	M : My_Int := (A + B) / 2;

begin
	for I in 1 .. M loop
		Put_Line ("Hello, World!");
	end loop;
end Main;
```

---

## 12. Record, Array & Pointers in Ada
### 12.1 Record
**Syntax of a `record`:**
```
type <Record_Name> is record
   Field1 : Type1;
   Field2 : Type2;
   Field3 : Type3;
end record;
```

**Example:**
`record_example.adb `
```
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
```

### 12.2 Array
**Syntax of `array`:**
```
type Array_Type is array (Index_Type range Range) of Element_Type;
```

**Example:**
`array_example.adb`
```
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
```

### 12.3 `access` types or Pointers
**Syntax of `access`:**
```
type Ptr_Type is access Target_Type;
```

**Example:**
`access_example.adb`
```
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
```

**Example:**
`pointer_to_function.adb `
```
with Ada.Text_IO; use Ada.Text_IO;

procedure Pointer_To_Function_Example is
	-- Step 1: Define the function's type (function pointer type)
	type Function_Access is access function (A, B : Integer) return Integer;

	-- Step 2: Define the actual function that matches the signature
	function Add (A, B : Integer) return Integer is
	begin
		return A + B;
	end Add;

	-- Step 3: Declare a variable of type Function_Access
	fp : Function_Access;

begin
	-- Step 4: Assign the Add function to fp
	fp := Add'Access;

	-- Step 5: Call the function using the pointer and display the result
	declare
		Result : Integer := fp.all(5, 10);
	begin
		Put_Line("Result of Add(5, 10): " & Integer'Image(Result));
	end;
end Pointer_To_Function_Example;
```


<!-- ## 1. Introduction to Ada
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

Ada is a powerful language, especially for critical applications. This tutorial has introduced core concepts and essential features, with examples for practice. -->
