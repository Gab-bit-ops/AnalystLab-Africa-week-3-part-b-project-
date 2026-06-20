use chinook;

show tables;


-----------------------------------------------------------------------------
----------------- VERIFY ROW COUNTS FOR EACH TABLE -------------------------- 

SELECT 
'Album' as TableName, count(*) as RowCount from album
union all select 'Artist', count(*) as RowCount from artist
union all select 'Customer', count(*) as RowCount from customer
union all select 'Employee', count(*) as RowCount from employee
union all select 'Genre', count(*) as RowCount from genre
union all select 'Invoice', count(*) as RowCount from invoice
union all select 'Invoiceline', count(*) as RowCount from invoiceline
union all select 'Mediatype', count(*) as RowCount from mediatype
union all select 'Playlist', count(*) as RowCount from playlist
union all select 'Playlisttrack', count(*) as RowCount from playlisttrack
union all select 'track', count(*) as RowCount from track;

----------------------------------------------------------------------------------------------------------------------------------------
-------------------- Core SQL Queries (SELECT, WHERE, ORDER BY GROUP BY, HAVING, Agg Functions) ----------------------------------------

------- Tracks longer than 5 minutes (300,000 ms)
Select TrackId, Name, Milliseconds 
from  chinook.track
Where Milliseconds > 300000
Order by  Milliseconds Desc;

------- Customer based in the USA
SELECT CustomerId, FirstName, LastName, City
FROM chinook.customer
Where Country = 'USA'
Order by City ASC;

---------- Number of Customer per Country
Select 
	 Country, count(CustomerId) as Total_Customer
	FROM chinook.customer
    Group by Country
    Order by Total_Customer Desc;
    
    ------- Average invoice value per country
    SELECT 
		BillingCountry, Round(Avg(Total), 2) as Avg_Invoice
        from chinook.invoice 
        Group by BillingCountry
        Order by Avg_Invoice Desc;


----------------------------------------------------------------------------------------
---------------------- Advanced SQL Concepts  -----------------------------------------

---- Show each album with its artist name

SELECT * FROM chinook.album;
SELECT * FROM chinook.artist;

Select
 artist.Name as ArtistName, album.Title as AlbumTitle
 from album
 Inner Join artist on album.ArtistId = artist.ArtistId
 Order by artist.Name Asc;
 
 ---- Show Track name, album title and artist name together
 
 Select 
 artist.Name as ArtistName, track.Name as TrackName, album.Title as AlbumTitle
 from track
 Inner Join album on track.AlbumId = album.AlbumId
 Inner Join  artist on album.ArtistId = artist.ArtistId
 Order by ArtistName Asc;
 
----- Show all artist, even those with no album

Select 
	artist.Name as ArtistName, album.Title as AlbumTitle
    From artist
    Left Join album on artist.ArtistId = album.ArtistId 
    Order by ArtistName Asc;
    
------ Show all Invoices, including customer details

SELECT * FROM chinook.invoice;
SELECT * FROM chinook.customer;

Select
	customer.FirstName as customerFirstName,
    customer.LastName as customerLastName,
    customer.Country as customerCountry,
    invoice.Total as  invoiceTotal,
	invoice.InvoiceDate as  invoiceDate
    from Customer
    Right Join invoice on customer.CustomerId = invoice.CustomerId
    Order by invoiceDate Desc;
    
----------------------------------------------------------------------------------------------
------------------------  Business Problem Solving --------------------------------------------

-------- 1. Top-performing customers
 
 Select 
	customer.FirstName as customerFirstName,
    customer.LastName as customerLastName,
    invoice.Total as invoiceTotal 
    From customer
    Left Join invoice on customer.CustomerId = invoice.CustomerId
    Order by invoiceTotal Desc;
    
-------- 2. Revenue Trends Over Time

Select
	Year(InvoiceDate) as Year, Sum(Total) as Revenue
    From invoice
    Group by Year
    Order by  Revenue Desc;
    
---- 3. Customer purchasing behavior

--- Which Customer are at risk (No purchased recently)

Select
	customer.CustomerId, 
    customer.FirstName,
    customer.LastName,
    Max(invoice.InvoiceDate) as Last_Purchase_Date,
    Datediff((Select Max(InvoiceDate) from invoice), Max(invoice.InvoiceDate)) as Days_Since_Last_Purchase 
    From customer
    Inner Join invoice on customer.CustomerId = invoice.CustomerId
    Group by customer.CustomerId, customer.FirstName, customer.LastName
    Order by  Days_Since_Last_Purchase Desc;


    
    
    






	