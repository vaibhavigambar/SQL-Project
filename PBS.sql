-- PROJECT NAME : PHOTOGRAPHY BOOKING SYSTEM

#  creating database
create database pro;
use pro;

# TABLE 1: CUSTOMER

-- creating table
create table customer( customer_id int primary key, customer_name varchar(50) not null, phone bigint unique, city varchar (50), email varchar(100) , age int);
-- insertion
insert into customer (customer_id, customer_name, phone, city, email, age) values (1, 'manasi', 987654321, 'mumbai', "manasi@gmail.com" , 30),(2, 'mohini', 997654339, 'nagpur', "mohini004@gmail.com" , 23),(3, 'rahul', 707654321, 'mumbai', "rahul@gmail.com" , 24),(4, 'amol', 847654330, 'nashik', "amol26@gmail.com" , 23),(5, 'khushi', 707654309, 'pune', "khushi12@gmail.com" , 20);
-- retrieve table
select * from customer;

# TABLE 2 : PHOTOGRAPHER

-- creation
create table photographer( p_id int primary key auto_increment, p_name varchar (50), specialization varchar(50), experience varchar(50), city varchar (50), salary int);
-- drop command
drop table photographer;
insert into photographer(p_name, specialization, experience, city, salary) values( 'Riya Joshi', 'Wedding', '2 years', 'mumbai', 30000), ( 'akash more', 'product', '5 years', 'thane', 40000),( 'priya patil', 'birthday', '2 years', 'mumbai', 2000),( 'Riya Joshi', 'Wedding', '7 years', 'pune', 35000),( 'amit shah', 'pre-Wedding', '4 years', 'navi mumbai', 2500);
select * from photographer;

# TABLE 3: BOOKING

-- creation
create table booking( b_id int primary key auto_increment, customer_id int, p_id int, event_type varchar(50), event_date date, amount int, statuss varchar(50), foreign key(customer_id) references customer(customer_id));
insert into booking (customer_id, p_id, event_type, event_date, amount, statuss) values( 3,1, 'wedding', "26-10-10", 60000, 'confirmed'),( 1,5, 'pre-wedding', "26-11-10", 10000, 'cancelled'),( 5,3, 'birthday', "26-09-01", 10000, 'pending'),( 4,2, 'product', "26-11-20", 40000, 'completed'),( 2,5, 'pre-wedding', "26-09-18", 35000, 'confirmed');select * from booking;
select * from booking;




########################################################################

-- queries

# TABLE : 1

-- update
update customer set age= 28 where customer_name= 'manasi';
select * from customer;

-- rename
alter table customer change city location varchar(50);
select * from customer;

-- order by clause
select * from customer order by customer_name desc;

-- group by clause
select location, count(*) as total_customer from customer group by location ;

-- sub query
select * from customer where age >(select avg (age) from customer);

-- aggregate fuction
select COUNT(customer_name) as total_customers from customer;

-- sub query
select max(esal) from empp where esal < (select max(esal) from empp where esal <(select max(esal) from empp));


-- in operator
select * from customer where city in('mumbai');

-- order by(ascending order)
select * from customer order by customer_name;

-- single row functions
select upper(customer_name) as cap_names from customer;
select lower(customer_name) as low_names from customer;
select concat(customer_name , city) as customer_info from customer;
select length(phone) as len from customer;
select substr(customer_name, 1, 3) as sub from customer;
select replace(customer_name, 'a', 'A') as new_name from customer;
select customer_name, ROUND(age / 3, 2) as rounded_age from customer;
select customer_name, age, MOD(age, 2) as remainder from customer;

-- windows function
-- rank()
select *, rank() over(order by city) as location from customer;

-- dens rank()
select *, dense_rank() over (order by city) as location from customer;

-- distinct clause
select distinct location as dis_location from customer;

-- limit with order by
select * from customer order by age asc limit 3;

-- null operator
select * from customer where email is null;

-- group by with having
select location, count(*) as total_customers from customer group by location having count(*)>1;

-- not null operator
select * from customer where email is not null;

#################################################################

# table : 2

-- update
update photographer set p_name= 'shital bhosale' where p_id= 4;
select * from photographer;

-- arithmetic operators
select p_name, salary, salary + 5000 as new_salary from photographer;
select p_name, salary, salary - 2000 as reduced_salary from photographer;
select p_name, salary, salary * 12 as annual_salary from photographer;
select p_name, salary, salary / 12 as monthly_salary from photographer;
select p_name, salary, mod(salary, 1000) as remainder from photographer;

-- Comparison Operators
select * from photographer where salary > 1000;
select * from photographer where salary = 35000;
select * from photographer where salary < 40000;
select * from photographer where salary >= 35000;
select * from photographer where salary <= 10000;
select * from photographer where salary  != 40000;

-- logical operators
-- and
select * from photographer where salary > 20000 AND city = 'mumbai';

-- or
select * from photographer where city = 'mumbai' OR city = 'pune';

select * from photographer where (city = 'mumbai' OR city = 'pune') AND salary > 20000;

-- not
select * from photographer where NOT salary = 30000;

-- alter
alter table photographer add charge_type varchar(50);

-- update the table info at a time
update photographer set 
charge_type= case p_id
when 1 then 'per day'
when 2 then 'package'
when 3 then 'per hour'
when 4 then 'per day'
when 5 then 'per hour'
end;
select * from photographer;

-- modify
alter table photographer modify salary bigint;
desc photographer;

-- agression functions & alising
select min(salary) as minimum_salary from photographer;
select max(salary) as maximum_salary from photographer;
select sum(salary) as total_salary from photographer;
select count(*) as total_count_of_salary from photographer;
select avg(salary) as average_of_salary from photographer;


-- windows functions
-- first value()
select *, first_value(salary) over(partition by specialization order by salary rows between unbounded preceding and unbounded following) as first_sal from photographer;

-- last value()
select *, last_value(salary) over(partition by specialization order by salary rows between unbounded preceding and unbounded following) as last_sal from photographer;

-- JOIN
-- inner join
select * from customer INNER JOIN photographer on  customer.customer_id= photographer.p_id;

#-- CROSS JOIN
SELECT * FROM customer cross join photographer;

-- comparison operators
select * from photographer where salary <= 30000;
select * from photographer where salary != 2000;
select * from photographer where salary <= 30000;
select * from photographer where salary <= 30000;

##################################################################

# TABLE : 3

-- like operator
select * from booking where event_date like '%09%';

-- between operator
select * from booking where amount between 20000 and 50000;
-- not between operator
select * from booking where amount not between 30000 and 45000;

-- windows fun(aggression)
select *, sum(amount) over(partition by p_id) as total_amount from booking;
select *, avg(amount) over(partition by p_id) as average_amount from booking;
select *, count(amount) over(partition by p_id) as total_count from booking;

-- row numbering()
select *, row_number() over(order by amount) as rowno from booking;
-- lag()
select *, lag(amount) over(partition by p_id order by amount) as lagvalues from booking;
-- lead()
select *, lead(amount) over(partition by p_id order by amount) as leadvalues from booking;

-- view
create view photographer_details as select p_id, event_type, event_date from booking;
select * from photographer_details;

# OUTER JOIN
-- left outer join
select * from customer left outer join booking on customer.customer_id= booking.b_id;

-- right outer join
select * from customer right outer join booking on customer.customer_id= booking.b_id;

-- full outer join
select * from customer left outer join booking on customer.customer_id= booking.b_id
									UNION
select * from customer right outer join booking on customer.customer_id= booking.b_id;

-- exist
select * from photographer p where exists( select 1 from booking b where  p.p_id = b.b_id);

-- not exist
select * from photographer p where  p_name='priya patil' and  NOT exists(select 1  from booking b where p.p_id = b.b_id);

-- limit
select * from photographer limit 3;

#################################################







