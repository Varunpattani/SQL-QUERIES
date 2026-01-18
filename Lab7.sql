-- Create the Customers table
CREATE TABLE Customers (
 Customer_id INT PRIMARY KEY,
 Customer_Name VARCHAR(250) NOT NULL,
 Email VARCHAR(50) UNIQUE
);
-- Create the Orders table
CREATE TABLE Orders (
 Order_id INT PRIMARY KEY,
 Customer_id INT,
 Order_date DATE NOT NULL,
 FOREIGN KEY (Customer_id) REFERENCES Customers(Customer_id)
);


--Part – A
--1. Handle Divide by Zero Error and Print message like: Error occurs that is - Divide by zero error.
Begin try
	declare @div int
	set @div = 10/0
	print 'division = ' + cast(@div as varchar)
End try
Begin catch
	Print 'Error occurs that is - Divide by zero error'
End catch

--2. Try to convert string to integer and handle the error using try…catch block.
Begin try
	declare @ans varchar(25)
	set @ans = 'hello'
	print cast(@ans as int)
End try
Begin catch
	Print 'Error occurs that is - String to int'
End catch

--3. Create a procedure that prints the sum of two numbers: take both numbers as integer & handle
--exception with all error functions if any one enters string value in numbers otherwise print result.
create or alter procedure PR_SUM
@a varchar(25), @b varchar(25)
as
begin
	Begin try
		declare @sum int
		set @sum = cast(@a as int) + cast(@b as int)
		print 'Sum = ' + cast(@sum as varchar)
	End try
	Begin catch
		Print 'Error occurs that is - Entered String value'
	End catch
end
exec PR_SUM '5', 'abx'

--4. Handle a Primary Key Violation while inserting data into customers table and print the error details
--such as the error message, error number, severity, and state.
begin try
	insert into Customers values(1,'VARUN','xox@gmail.com')
end try
begin catch
	print 'Error Message = ' + error_message()
	print 'Error Number = ' + cast(error_number() as varchar)
	print 'Error Severity = ' + cast(error_severity() as varchar)
	print 'Error Stater = ' + cast(error_state() as varchar)
end catch
--5. Throw custom exception using stored procedure which accepts Customer_id as input & that throws
--Error like no Customer_id is available in database.
create or alter proc PR_VALID
@id int
as
begin
	If not exists (select 1 from Customers where Customer_id = @id)
	begin
		throw 51000,'No customer',1;
	end
	else
		print 'exists'
end
exec PR_VALID 1
--Part – B
--6. Handle a Foreign Key Violation while inserting data into Orders table and print appropriate error
--message.
begin try
	insert into orders values (1,69,getdate())
end try
begin catch
	print 'Foreign Key Violation'
end catch

--7. Throw custom exception that throws error if the data is invalid.
create or alter proc PR_VALID
@id int
as
begin
	If not exists (select 1 from Customers where Customer_id = @id)
	begin
		throw 51000,'No customer',1;
	end
	else
		print 'exists'
end

--8. Create a Procedure to Update Customer’s Email with Error Handling
create or alter proc PR_CUSTOMER_EMAIL
@ID INT,@EMAIL VARCHAR(25)
AS
BEGIN
	BEGIN TRY
		UPDATE Customers SET Email = @EMAIL where Customer_id = @ID
	END TRY
	begin catch
		print 'No success'
	end catch
end
--Part – C
--9. Create a procedure which prints the error message that “The Customer_id is already taken. Try another
--one”.
create or alter proc PR_CUSTOMER_ID
@id int
as
begin
	if exists (select 1 from Customers where Customer_id = @id)
	begin
		throw 52000 ,'The Customer_id is already taken. Try another one',1
	end
	else 
		print 'No match '
end--10. Handle Duplicate Email Insertion in Customers Table.+