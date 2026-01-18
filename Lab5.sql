-- Creating PersonInfo Table
CREATE TABLE PersonInfo (
 PersonID INT PRIMARY KEY,
 PersonName VARCHAR(100) NOT NULL,
 Salary DECIMAL(8,2) NOT NULL,
 JoiningDate DATETIME NULL,
 City VARCHAR(100) NOT NULL,
 Age INT NULL,
 BirthDate DATETIME NOT NULL
);
-- Creating PersonLog Table
CREATE TABLE PersonLog (
 PLogID INT PRIMARY KEY IDENTITY(1,1),
 PersonID INT NOT NULL,
 PersonName VARCHAR(250) NOT NULL,
 Operation VARCHAR(50) NOT NULL,
 UpdateDate DATETIME NOT NULL
);
drop table PersonLog

--Part – A
--1. Create a trigger that fires on INSERT, UPDATE and DELETE operation on the PersonInfo table to display
--a message “Record is Affected.”
create Trigger TR_RECORD_AFF
ON PersonInfo
after INSERT, UPDATE, DELETE
as
begin
	Print 'Record is Affected'
end

insert into PersonInfo values(101,'var',250000,'2005-09-23','Jamnagar',23,'2005-09-23')

--2. Create a trigger that fires on INSERT, UPDATE and DELETE operation on the PersonInfo table. For that,
--log all operations performed on the person table into PersonLog.
create or alter Trigger TR_ADD_PERSONLOG
ON PersonInfo
after INSERT
as
begin
	declare @pid int,@pname varchar(25)
	select @pid = PersonID, @pname = PersonName from inserted
	insert into PersonLog values (@pid,@pname,'Insert',GETDATE())
end

insert into PersonInfo values(102,'dum',240000,'2006-09-23','ramnagar',13,'2015-09-23')

create or alter Trigger TR_UP_PERSONLOG
ON PersonInfo
after Update
as
begin
	declare @pid int,@pname varchar(25)
	select @pid = PersonID, @pname = PersonName from inserted
	insert into PersonLog values (@pid,@pname,'Update',GETDATE())
end
update PersonInfo set PersonName = 'Hello' where PersonID = 104

create or alter Trigger TR_DEL_PERSONLOG
ON PersonInfo
after delete
as
begin
	declare @pid int,@pname varchar(25)
	select @pid = PersonID, @pname = PersonName from deleted
	insert into PersonLog values (@pid,@pname,'Delete',GETDATE())
end

delete from PersonInfo where PersonID = 102
select * from PersonLog

--3. Create an INSTEAD OF trigger that fires on INSERT, UPDATE and DELETE operation on the PersonInfo
--table. For that, log all operations performed on the person table into PersonLog.
create trigger TR_INS_INS
on PersonInfo
instead of insert
as
begin
	declare @pid int,@pname varchar(25)
	select @pid = PersonID, @pname = PersonName from inserted
	insert into PersonLog values (@pid,@pname,'INSERT',GETDATE())
END
drop trigger TR_INS_INS
create trigger TR_INS_UPD
on PersonInfo
instead of update
as
begin
	declare @pid int,@pname varchar(25)
	select @pid = PersonID, @pname = PersonName from inserted
	insert into PersonLog values (@pid,@pname,'UPDATE',GETDATE())
END

create or alter trigger TR_INS_DEL
on PersonInfo
instead of delete
as
begin
	declare @pid int,@pname varchar(25)
	select @pid = PersonID, @pname = PersonName from deleted
	insert into PersonLog values (@pid,@pname,'DELETE',GETDATE())
END

delete from PersonInfo where PersonID = 101
select * from PersonLog
select * from PersonInfo

--4. Create a trigger that fires on INSERT operation on the PersonInfo table to convert person name into
--uppercase whenever the record is inserted.
create trigger TR_UPPER
on PersonInfo
after insert
as
begin
	declare @id int,@up varchar(25)
	select @id = PersonId,@up = PersonName from inserted
	update PersonInfo set PersonName = upper(@up) where PersonID = @id
end
insert into PersonInfo values(103,'hi',50000,'2008-09-23','Rajkot',3,'2005-09-13')


--5. Create trigger that prevent duplicate entries of person name on PersonInfo table.
create or alter trigger TR_DUP_NAME
on PersonInfo
instead of Insert
as
begin
	insert into PersonInfo select * from inserted 
	where PersonName not in (select PersonName from PersonInfo)
end
insert into PersonInfo values (106,'vaaaar',250000,'2005-09-23','Jamnagar',23,'2005-09-23')

drop trigger TR_DUP_NAME
--6. Create trigger that prevent Age below 18 years.
create trigger TR_AGE_18_limit
on PersonInfo
instead of insert
as 
begin
	declare @age int
	select @age = Age from inserted
	insert into PersonInfo select * from inserted where @age>18
end
insert into PersonInfo values (108,'vaaaar',250000,'2005-09-23','Jamnagar',5,'2005-09-23')

	

--Part – B
--7. Create a trigger that fires on INSERT operation on person table, which calculates the age and update
--that age in Person table.
create trigger TR_CAL_AGE
on PersonInfo
after insert
as
begin
	declare @id int,@age int,@dob datetime
	select @id = PersonID,@dob = BirthDate from inserted
	set @age = DATEDIFF(YEAR,@dob,GETDATE())
	update PersonInfo set Age = @age where PersonID = @id
end

insert into PersonInfo values(104,'hi',50000,'2008-09-23','Rajkot',0,'2005-09-13')
select * from PersonInfo
	
--8. Create a Trigger to Limit Salary Decrease by a 10%.
create or alter trigger TR_LIMIT_SAL
on PersonInfo
after update
as
begin
	declare @id int,@sal int,@newSal int
	select @sal = Salary from deleted
	select @id = PersonID,@newSal = Salary from inserted
	if((@sal - (@sal*0.1)) < @newSal)
		update PersonInfo set Salary = (@sal - (@sal*0.1)) where PersonID = @id
end

update PersonInfo set Salary = 47000 where PersonID = 103
--Part – C
--9. Create Trigger to Automatically Update JoiningDate to Current Date on INSERT if JoiningDate is NULL
--during an INSERT.
create trigger TR_JOIN_DATE
on PersonInfo
after insert
as
begin
	declare @id int,@jdate datetime
	select @id = PersonId, @jdate = JoiningDate from inserted
	if(@jdate is null)
	update PersonInfo set JoiningDate = GETDATE() where PersonID = @id
end
insert into PersonInfo values(106,'hi',50000,null,'Rajkot',0,'2005-09-13')

--10. Create DELETE trigger on PersonLog table, when we delete any record of PersonLog table it prints
--‘Record deleted successfully from PersonLog’.
create trigger TR_ON_DELETE
on PersonInfo
after DELETE
as
begin
	PRINT 'Record deleted successfully from PersonLog'
end
DELETE FROM PersonInfo where PersonID = 106
