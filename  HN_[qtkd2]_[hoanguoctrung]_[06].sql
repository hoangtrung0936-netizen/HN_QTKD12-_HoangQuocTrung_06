create database CinemaManagement;
use CinemaManagement;

create table movies(
	MovieId varchar(10) primary key,
	MovieTitle VARCHAR(100) not null,
	Genre VARCHAR(50),
	Duration INT
);

create table Customers(
	CustomerId VARCHAR(10) primary key,
	FullName VARCHAR(100) not null,
	PhoneNumber VARCHAR(15) unique,
	BirthYear INT
);

create table Tickets(
	MovieId VARCHAR(10),
	foreign key(movieid) references movies(movieid),
	CustomerId VARCHAR(10),
	foreign key (CustomerId) references customers(Customerid),
	ShowDate DATE,
	Price DECIMAL(10, 2)
);

insert into Movies
values ('P01', 'ATicketsngers: Endgame', 'Hanh Dong', 180),
('P02', 'The Notebook', 'Tinh Cam', 120),
('P03', 'Spider-Man: No Way Home', 'Hanh Dong', 150);

insert into Customers
values ('KH01', 'Nguyen Van Tuan', '0912345678', 1995),
('KH02', 'Tran Thi Hoa', '0923456789', 2000),
('KH03', 'Le Van Nam', '0934567890', 1998),
('KH04', 'Pham Thi Lan', '0945678901', 2002),
('KH05', 'Hoang Van Binh', '0956789012', 1990);

insert into tickets
values ('P01', 'KH01', '2023-11-01', 100000),
('P01', 'KH02', '2023-11-01', 100000),
('P02', 'KH01', '2023-11-02', 80000),
('P03', 'KH02', '2023-11-03', 90000),
('P03', 'KH03', '2023-11-03', 90000),
('P01', 'KH04', '2023-11-05', 100000),
('P02', 'KH05', '2023-11-06', 80000);

update movies
set duration=130
where movieid='p02';

update tickets
set price=50000
where movieid='p02' and customerid='kh01';

delete tickets
from tickets
where customerid='kh05'and movieid='p05';

select movieid movie,MovieTitle
from movies
where genre='hanh dong';

select fullname,phonenumber
from customers
where BirthYear>2000;

select MovieId, CustomerId, ShowDate
from tickets
where price>=100000;

select*
from customers
where fullname like '%van%';

select*
from tickets
order by showdate asc;

select*
from movies
order by Duration desc
limit 1;






