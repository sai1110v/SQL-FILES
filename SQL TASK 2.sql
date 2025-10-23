use training

create table customer(customerid int, firstname varchar(10), lastname varchar(15), city varchar(50), country varchar(50), phone varchar(20))


create table orders(order_id int, orderdate date, ordernumber varchar(10), customer_id int, totalamount int)

sp_help orders

create table products(sno int identity(1,1), product_id int, productname char(10), unitprice int)

create table orderitem(id int, order_id char(10), product_id char(10), unitprice int, quantity int)
-------------------------------------------------------------------------------------------------------
alter table customer alter column customerid int not null

alter table customer add constraint customerid_primary  primary key(customerid)

alter table customer  alter column firstname varchar(30) 

alter table customer alter column firstname varchar(30) not null

alter table customer alter  column lastname varchar(30) not null

alter table customer alter column city varchar(20)

alter table customer alter column country varchar(20)

alter table customer add constraint city_check check (city='kakinada' or city='rajahmundry')

alter table customer add constraint country_check check (country='india')

alter table customer alter column phone bigint

alter table customer add email_id varchar(50)
----------------------------------------------------------------------------------------
alter table orders alter column order_id int not null

alter table orders add constraint order_id_primary  primary key(order_id)

alter table orders alter column orderdate datetime

alter table orders add constraint orderdate_default default(getdate()) for orderdate

alter table orders add constraint customer_id_fk foreign key (customer_id) references customer (customerid)


alter table orders alter column customer_id int not null

alter  table orders alter column totalamount float
-----------------------------------------------------------------------------------------------
alter table products alter column product_id int not null

alter table products add constraint product_id_primary  primary key(product_id)

alter table products alter column productname varchar(30)

alter  table products alter column unitprice float

alter table products add color varchar(20)

alter table products add  descriptions varchar(50) 

alter table products add constraint color_check check (color= 'red' or color= 'green' or color='blue')

alter table products alter column color varchar(20) not null

sp_help products
--------------------------------------------------------------------------------------------------
alter table orderitem alter column id int not null

alter table orderitem add constraint id_primary  primary key(id)

alter table orderitem alter column order_id int

alter table orderitem add constraint order_id_fk foreign key (order_id) references orders (order_id)

alter table orderitem alter column order_id int not null

alter table orderitem alter column product_id int


alter table orderitem add constraint product_id_fk foreign key (product_id) references products (product_id)

alter table orderitem alter column product_id int not null


alter table orderitem alter column unitprice float not null


alter table orderitem add constraint quantity_default default  (0) for quantity
---------------------------------------------------------------------------------------------------------------------
insert into customer (customerid, firstname, lastname, city, country, phone, email_id) values 
(1, 'vegisetti', 'sai', 'rajahmundry', 'india', 7569935612, 'sai@gmail.com')

insert into customer(customerid, firstname, lastname, city, country, phone, email_id) values 
(2, 'sure', 'shravan', 'kakinada', 'india', 9989106178, 'shravan@gmail.com'),
(3, 'yadlapalli', 'vamsi', 'rajahmundry', 'india', 1234567890, 'vamsi@gmail.com'),
(4, 'abbina', 'hima', 'kakinada', 'india', 8688043496, 'hima@gmail.com')

select * from customer

insert into orders(order_id, ordernumber, customer_id, totalamount) values 
(1, 1224, 1, 535 )

insert into orders(order_id, ordernumber, customer_id, totalamount) values 
(2, 1225, 2, 235 ),
(3, 1226, 3, 864 ),
(4, 1227, 4, 766 )

select * from orders

insert into products(product_id, productname, unitprice, color, descriptions) values
(11, 'clothes', 100, 'red', 'tshirts'),
(12, 'brush', 20, 'green', 'toothbrush'), 
(13, 'mobile', 1000, 'blue', 'androidmobile'),
(14, 'toys', 300, 'blue', 'kidstoys')

select * from products

truncate table products

insert into orderitem(id, order_id, product_id,unitprice) values
(1, 1, 11, 100),
(2, 2, 12, 200),
(3, 3, 13, 300), 
(4, 4, 14, 350)


select * from orderitem