
CREATE TABLE Products (
 Product_id INT PRIMARY KEY,
 Product_Name VARCHAR(250) NOT NULL,
 Price DECIMAL(10, 2) NOT NULL
);
INSERT INTO Products (Product_id, Product_Name, Price) VALUES
(1, 'Smartphone', 35000),
(2, 'Laptop', 65000),
(3, 'Headphones', 5500),
(4, 'Television', 85000),
(5, 'Gaming Console', 32000);

--Part - A
--1. Create a cursor Product_Cursor to fetch all the rows from a products table.
declare @Pid int, @Pname varchar(25),@Price DECIMAL(10, 2);

declare Product_Cursor Cursor for
select Product_id,Product_Name,Price from Products 

open Product_Cursor

fetch next from Product_Cursor into @Pid,@Pname,@Price

while @@FETCH_STATUS = 0
Begin
	print 'Procduct id : ' + cast(@Pid as varchar) + ' Product Name : ' 
	+ @Pname + '      Price: ' + cast(@Price as varchar)
	fetch next from Product_Cursor into @Pid,@Pname,@Price
end
close Product_Cursor
deallocate Product_Cursor

--2. Create a cursor Product_Cursor_Fetch to fetch the records in form of ProductID_ProductName.
--(Example: 1_Smartphone)
declare @Pid int, @Pname varchar(25);

declare Product_Cursor_Fetch Cursor for
select Product_id,Product_Name from Products 

open Product_Cursor_Fetch

fetch next from Product_Cursor_Fetch into @Pid,@Pname

while @@FETCH_STATUS = 0
Begin
	print cast(@Pid as varchar) + '_' + @Pname
	fetch next from Product_Cursor_Fetch into @Pid,@Pname
end
close Product_Cursor_Fetch
deallocate Product_Cursor_Fetch

--3. Create a Cursor to Find and Display Products Above Price 30,000.
declare @Pid int, @Pname varchar(25),@Price int;

declare Product_Cursor_Above3K Cursor for
select Product_id,Product_Name,Price from Products 

open Product_Cursor_Above3K

fetch next from Product_Cursor_Above3K into @Pid,@Pname,@Price

while @@FETCH_STATUS = 0
Begin
	if (@Price>30000)
	select @Pid,@Pname,@Price
	fetch next from Product_Cursor_Above3K into @Pid,@Pname,@Price
end
close Product_Cursor_Above3K
deallocate Product_Cursor_Above3K

--4. Create a cursor Product_CursorDelete that deletes all the data from the Products table.
declare @Pid int;

declare Product_Cursor_DeleteAll Cursor for
select Product_id from Products

open Product_Cursor_DeleteAll

fetch next from Product_Cursor_DeleteAll into @Pid

while @@FETCH_STATUS = 0
Begin
	delete from Products where Product_id = @Pid
	fetch next from Product_Cursor_DeleteAll into @Pid
end
close Product_Cursor_DeleteAll
deallocate Product_Cursor_DeleteAll

select * from Products
drop table Products


--Part – B
--5. Create a cursor Product_CursorUpdate that retrieves all the data from the products table and increases
--the price by 10%.
declare @Pid int, @Pname varchar(25),@Price DECIMAL(10, 2);

declare Product_CursorUpdate Cursor for
select Product_id,Product_Name,Price from Products 

open Product_CursorUpdate

fetch next from Product_CursorUpdate into @Pid,@Pname,@Price

while @@FETCH_STATUS = 0
Begin
	update Products set  Price = @Price + @Price*0.1 where Product_id = @Pid
	select * from Products where Product_id = @Pid
	fetch next from Product_CursorUpdate into @Pid,@Pname,@Price
end
close Product_CursorUpdate
deallocate Product_CursorUpdate

--6. Create a Cursor to Rounds the price of each product to the nearest whole number.
declare @Pid int,@Price int;

declare Product_CursorRound Cursor for
select Product_id,Price from Products 

open Product_CursorRound

fetch next from Product_CursorRound into @Pid,@Price

while @@FETCH_STATUS = 0
Begin
	update Products set  Price = ROUND(@Price,0) where Product_id = @Pid
	select * from Products where Product_id = @Pid
	fetch next from Product_CursorRound into @Pid,@Price
end
close Product_CursorRound
deallocate Product_CursorRound

--Part – C
--7. Create a cursor to insert details of Products into the NewProducts table if the product is “Laptop”
--(Note: Create NewProducts table first with same fields as Products table)
CREATE TABLE NewProducts (
 Product_id INT PRIMARY KEY,
 Product_Name VARCHAR(250) NOT NULL,
 Price DECIMAL(10, 2) NOT NULL
);

declare @Pid int,@Pname varchar(25),@Price int;

declare Product_CursorInsert_New Cursor for
select Product_id,Product_Name,Price from Products 

open Product_CursorInsert_New

fetch next from Product_CursorInsert_New into @Pid,@Pname,@Price

while @@FETCH_STATUS = 0
Begin
	insert into NewProducts values (@Pid,@Pname,@Price)
	select * from NewProducts 
	fetch next from Product_CursorInsert_New into @Pid,@Pname,@Price
end
close Product_CursorInsert_New
deallocate Product_CursorInsert_New

--8. Create a Cursor to Archive High-Price Products in a New Table (ArchivedProducts), Moves products
--with a price above 50000 to an archive table, removing them from the original Products table.
CREATE TABLE ArchivedProducts (
 AProduct_id INT PRIMARY KEY,
 AProduct_Name VARCHAR(250) NOT NULL,
 APrice DECIMAL(10, 2) NOT NULL
);

declare @Pid int,@Pname varchar(25),@Price int;

declare Product_CursorMove Cursor for
select Product_id,Product_Name,Price from Products 

open Product_CursorMove

fetch next from Product_CursorMove into @Pid,@Pname,@Price

while @@FETCH_STATUS = 0
Begin
	if (@Price>50000)
		begin
			insert into ArchivedProducts values (@Pid,@Pname,@Price)
			delete from Products where Product_id = @Pid
			select * from ArchivedProducts
		end
	fetch next from Product_CursorMove into @Pid,@Pname,@Price
end
close Product_CursorMove
deallocate Product_CursorMove
