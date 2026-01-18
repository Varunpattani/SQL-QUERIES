CREATE TABLE EMPLOYEEDETAILS
(
	EmployeeID Int Primary Key,
	EmployeeName Varchar(100) Not Null,
	ContactNo Varchar(100) Not Null,
	Department Varchar(100) Not Null,
	Salary Decimal(10,2) Not Null,
	JoiningDate DateTime Null
)
CREATE TABLE EmployeeLogs (
    LogID INT PRIMARY KEY IDENTITY(1,1),
    EmployeeID INT NOT NULL,
	EmployeeName VARCHAR(100) NOT NULL,
    ActionPerformed VARCHAR(100) NOT NULL,
    ActionDate DATETIME NOT NULL
);

--After trigger
--1)	Create a trigger that fires AFTER INSERT, UPDATE, and DELETE operations on the EmployeeDetails table to display the message "Employee record inserted", "Employee record updated", "Employee record deleted"
create or alter trigger TR_INS_PR
on EMPLOYEEDETAILS
after insert
as
begin
	Print 'Employee record inserted'
end

select * from EMPLOYEEDETAILS 
insert into EMPLOYEEDETAILS values (103,'varun',789,'comp',23000,'1999-05-02')

create or alter trigger TR_UPD_PR
on EMPLOYEEDETAILS
after update
as
begin
	Print 'Employee record updated'
end
update EMPLOYEEDETAILS set EmployeeName = 'hell' where EmployeeID = 101

create or alter trigger TR_DEL_PR
on EMPLOYEEDETAILS
after delete
as
begin
	Print 'Employee record deleted'
end
delete from EMPLOYEEDETAILS where EmployeeID = 103

--2)	Create a trigger that fires AFTER INSERT, UPDATE, and DELETE operations on the EmployeeDetails table to log all operations into the EmployeeLog table.
create or alter trigger TR_LOG_INS
on EMPLOYEEDETAILS
after insert
as
begin
	declare @eid int,@ename varchar(25)
	select @eid = EmployeeID, @ename = EmployeeName from inserted
	insert into EmployeeLogs values (@eid,@ename,'insert',GETDATE())

end

create trigger TR_LOG_UPD
on EMPLOYEEDETAILS
after UPDATE
as
begin
	declare @eid int,@ename varchar(25)
	select @eid = EmployeeID, @ename = EmployeeName from inserted
	insert into EmployeeLogs values (@eid,@ename,'update',GETDATE())

end
update EMPLOYEEDETAILS set EmployeeName = 'DADAD2Q3EQ' WHERE EmployeeID = 103
create or alter trigger TR_LOG_DEL
on EMPLOYEEDETAILS
after delete
as
begin
	declare @eid int,@ename varchar(25)
	select @eid = EmployeeID, @ename = EmployeeName from deleted
	insert into EmployeeLogs values (@eid,@ename,'deleted',GETDATE())

end
DELETE FROM EMPLOYEEDETAILS where EmployeeID = 103
SELECT * FROM EmployeeLogs
--3)	Create a trigger that fires AFTER INSERT to automatically calculate the joining bonus (10% of the salary) for new employees and update a bonus column in the EmployeeDetails table.

--4)	Create a trigger to ensure that the JoiningDate is automatically set to the current date if it is NULL during an INSERT operation.

--5)	Create a trigger that ensure that ContactNo is valid during insert (Like ContactNo length is 10)

