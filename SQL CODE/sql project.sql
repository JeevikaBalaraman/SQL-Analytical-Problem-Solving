create schema sql_project

use sql_project
section 1
1
select * from students 
where age > 20
order by age desc
2       
select distinct city from students
3
select * from employees
order by salary desc
limit 3
4
select * from employees
where salary between 40000 and 90000
5
select id,dept_name,salary as high_salary
from departments as d
inner join employees as e
using (id)
where dept_name="Sales" or dept_name ="Marketing" and salary > 50000
6
select * from customers
where customer_name like 'A%a'
7
select * from products
where category != "Electronics"
8
select * from employees
where bonus = 0
9
select * from orders 
where order_date like '2024-01%'
order by order_date desc 
10
select * from students
where age not between 18 and 22
11
select*,
case
when salary >= 72000 then "senior"
when salary between 40000 and 60000 then  "mid"
else "junior"
end as salary
from employees
12
select count(name),city from students
group by city
13
select d.dept_name,sum(e.salary) from departments as d
right join employees as e
on e.dept_id=d.id
group by d.dept_name
order by sum(e.salary) desc
14
select * from students limit 3,8
15
select * from customers
where email =''

section 2
16
select CONCAT(name) AS full_name
from employees
17
select upper(product_name) from products
18
select length(customer_name)from customers 
19
select left(product_name , 4) as frist_4_letter 
from products
20
select replace(product_name,"iPhone","Mobile") as replace_name from products
21
select trim(customer_name) from customers 
22
select e.name as emp_name , e.salary as income 
from employees as e
23
select concat(product_name," ",category)as combined from products
24
select lower(city) from customers
25
select customer_name,
left(customer_name,3) as frist_name,
right(customer_name,3) as last_name
from customers

section 3
26
select e.id,
concat(e.name," ",d.dept_name) as emp_dept
from employees as e
inner join departments as d
on e.id=d.id
27
select e.name,d.dept_name from employees as e
left join departments as d
on e.id=d.id
28
select d.id, d.dept_name
from departments d
left join employees e
on d.id = e.dept_id
where e.id is null;

29
select e.name,m.name as man_name
from employees as e
left join employees as m
on e.manager_id=m.id

30
select customer_name,sum(order_amount) as total_order_atm
from customers as c left join orders 
as r on c.id = r.customer_id
group by customer_name
31
select c.id,o.order_amount ,c.customer_name from customers as c
left join orders as o
on c.id=o.customer_id
having o.order_amount is null
32
select * from products as p
where not exists(select 1 from sales as s
where s.product_id=p.id)
33
select p.product_name,p.category,sum(s.qty * p.price) as total_sales
from products p
left join sales as s
on p.id = s.product_id
group by product_name,category
34
select e.id ,e.name,d.location from employees as e
left join departments as d
on e.dept_id=d.id
where location = 'Delhi'
35
select sum(o.customer_id)as order_plc ,c.customer_name,c.city
from orders as o
left join customers as c
on c.id=o.customer_id
group by c.customer_name,c.city
36
select e.name,e.salary as emp_salary, 
m.name,m.salary as man_salary
from employees as e
left join employees as m
on e.manager_id=m.id
where e.salary > m.salary 
37
select d.id,d.dept_name,sum(e.salary) as total_salary
from departments d
left join employees as e
on e.dept_id = d.id
group by d.dept_name,d.id
38
select o.order_id,o.order_date,p.product_name,p.category,oi.quantity,c.*
from orders as o
left join customers as c
on c.id=o.customer_id
left join order_items as oi
on o.order_id = oi.order_id
left join products as p
on p.id=oi.product_id
39
....

40
select sum(e.dept_id) as more_3,d.dept_name
from departments as d
left join employees as e
on e.dept_id= d. id
group by d.dept_name
having more_3 >3
section 4
41
select count(id) from employees
42
select d.dept_name ,avg(e.salary)
from departments as d
left join employees as e
on d.id=e.dept_id
group by d.dept_name
43
select d.dept_name ,
max(e.salary)as max_salary,min(e.salary)as min_salary
from departments as d
left join employees as e
on d.id=e.dept_id
group by d.dept_name
44
select c.customer_name,o.customer_id,count(o.order_id) as order_count
from customers as c
left join orders as o
on o.customer_id=c.id
group by c.customer_name,o.customer_id
45
select s.sale_date ,sum(s.qty * p.price) as total_sale
from sales as s
inner join products as p
on p.id = s.product_id
group by s.sale_date
46
select p.id ,p.product_name ,sum(s.qty)
from sales as s
inner join products as p
on p.id = s.product_id
group by p.id ,p.product_name
having sum(s.qty) >10
47
select d.dept_name ,avg(e.salary)
from departments as d
left join employees as e
on d.id=e.dept_id
group by d.dept_name
having avg(e.salary)>60000
48
select city,count(city)from students
group by city
having count(city) >2
49
select c.id ,c.customer_name,count(o.order_id) as orderss
from customers as c
left join orders as o
on c.id=o.customer_id
group by c.id,c.customer_name
having count(o.order_id)>2
50
select p.category,sum(s.qty*p.price) as revenue
from products as p
inner join sales as s
on p.id=s.product_id
group by p.category
51
select e.name,d.dept_name,e.salary
from employees as e
inner join departments as d
on e.dept_id = d.id
where e.salary >(select avg(e1.salary)from employees e1
where e1.dept_id = e.dept_id)
52
select count(id) from employees as get_bonus
where bonus = 0
53
select e.name,d.dept_name,e.salary
from employees as e
inner join departments as d
on e.dept_id = d.id
where e.salary = (select max(e1.salary)from employees e1
where e1.dept_id = e.dept_id)
54
select sale_date ,sum(sales_amount)as daily_sales
from sales 
group by sale_date
having daily_sales >(select avg(sales_amount) from sales )
55
select p.category ,sum(s.qty*p .price) as total_inventory
from  products as p
inner join sales as s
on s.product_id = p.id
group by p.category 
section 5
56
select id,name,salary from employees as e
where salary > (select avg(salary) from employees) 
order by salary desc
57
select id,name,mark from students as e
where mark > (select avg(mark) from students) 
order by mark desc
58
select c.id, c.customer_name
from customers as c where exists (select 1 from orders as o 
where o.customer_id = c.id)
59
select c.id, c.customer_name
from customers as c where not exists (select 1 from orders as o 
where o.customer_id = c.id)
60
select product_name , price from products
where price>(select avg(price) from products)
61
select name,id,salary from employees 
order by salary desc
limit 1,1
62
select dept_name , sum(salary)
as dept_salary from employees
as e left join departments as d
on e.dept_id = d.id
group by dept_name
having dept_salary > ( select avg(salary) 
from employees )
63
select c.id,c.customer_name
from customers as c
inner join orders as o
on o.customer_id=c.id
inner join order_items as oi
on o.order_id = oi.order_id
inner join products as p
on oi.product_id=p.id
where p.product_name in ("laptop" , "mobile")
group by c.id,c.customer_name
64
select e.id,e.name,d.dept_name ,e.salary 
from employees as e
inner join departments as d
on e.dept_id=d.id
where e.salary=(select max(e1.salary)from employees e1
where e1.dept_id=e.dept_id)
65
select p.product_name ,s.qty as sold_prt
from products as p
inner join sales as s
on s.product_id =p.id
where s.qty>(select avg(qty) from sales )
66
select customer_name,order_id,
order_date,order_amount
from customers as c  left join
orders as r on c.id = r.customer_id
where order_date = (select max(order_date) from orders
as r2 where r2.customer_id = r.customer_id)
67
select e.id ,e.name,d.dept_name from employees as e
left join departments as d
on e.dept_id= d.id
where bonus =0
68
select customer_name , sum(order_amount)
as total_spent
from customers as c left join 
orders as r on c.id = r.customer_id
group by customer_name 
having total_spent > 10000

69
select e.name , e.salary ,
m.name as m_name , m.salary as m_salary
from employees as e left join employees 
as m on e.manager_id = m.id
where  m.salary > e.salary 

70
select product_name,sum(qty) top_selling
from products as p left join 
sales as s on p.id = s.product_id
group by product_name
order by top_selling desc limit 3

71
select name , dept_name , salary ,
dense_rank ()
over (partition by dept_name order by salary desc)
as dept_salary_rank
from employees as e left join 
departments as d on e.dept_id = d.id

72
select sale_date,
SUM(sales_amount) as daily_sales,
SUM(SUM(sales_amount)) over (order by sale_date
) as running_total from sales
group by sale_date
order by sale_date

73
select name , dept_name , salary
from (
select e.name , d.dept_name , e.salary,
dense_rank ()
over(partition by d.dept_name order by e.salary desc)
as top_salary from 
employees as e left join 
departments as d on e.dept_id = d.id) as ranks
where top_salary <=2

74
select sale_date ,avg(sales_amount) as day_avg
from sales group by sale_date
order by sale_date desc limit 3

75
select order_id,order_date,
order_amount,
row_number() over (
order by order_date) as row_num
from orders

76
select sale_date,sales_amount,
max(sales_amount) over (
partition by sale_date ) as
highest_sale from sales

77
select e.name,d.dept_name,
e.salary,avg(e.salary) over (
partition by e.dept_id) as dept_avg_salary
from employees e left join departments d
on e.dept_id = d.id

78
select e.name,d.dept_name,e.salary,
avg(e.salary) over (partition by e.dept_id
) as dept_avg_salary
from employees e left join departments d
on e.dept_id = d.id;

79
select customer_name,total_spent,
rank() 
over (order by total_spent desc) 
as customer_rank
from ( select c.customer_name,
sum(o.order_amount) as total_spent
from customers c left join orders o
on c.id = o.customer_id
group by c.customer_name) as ranks

81
insert into students
values
(9,'jeeva',22,'kpm',90),
(10,'barath',23,'vepaddai',99),
(11,'subha',22,'kpm',96)
82
update employees e
join departments d
on e.dept_id = d.id
set e.salary = e.salary * 1.10
where d.dept_name = 'Sales'
83
delete from customers
where id not in (select customer_id from orders)

84
start transaction;
update accounts
set balance=balance-1000
where id=1
rollback
update accounts 
set balance=balance+1000
where id=2
commit

85
truncate table eventss

86
create or replace view high_salary_emp as
select * from employees
where  salary>70000
select * from high_salary_emp

87
create or replace view view_table as 
select * from employees 
order by salary desc

update view_table
set bonus= 3500
where id=2 and 7

select * from view_table

88
drop view view_table

89
create index jeeva on customers(email)
show index from customers

90
show index from orders

91
delimiter //
create procedure emp_detail(in emp_id int)
begin
select * from employees
where id=emp_id;
end//
delimiter ;

call  emp_detail(1);

92
delimiter //
create procedure total_order()
select count(*) from orders;
end //
delimiter ;

call total_order()

93
delimiter //
create function calculate_tax(amount int)
returns int
deterministic
begin
return amount*0.10;
end //

delimiter ;
select calculate_tax(10000);

94
create table loggs(
id int,
name varchar(100),
age int,
date datetime,
type varchar(100))

create table log_table(
id int,
name varchar(100),
age int,
date datetime,
type varchar(100))


delimiter //
create trigger log_table
before insert on loggs
for each row
begin 
insert into log_table
values(new.id,new.name,new.age,now(),'ins');
end //
delimiter ;

insert into loggs
values
(1,'kavi',23,'2026-02-04','student')

select * from loggs;
select * from log_table;

95
delimiter //
create trigger customers_delete
after delete on customers
for each row
begin
insert into loggs()
values('delete customer',now());
end //
delimiter ;

96
create event deleting_old_logs
on schedule every 1 month
starts'2026-03-01 12:00:00'
do
delete from logs
where log_date<curdate()-interval 1 year;






