create table order1(ID INt, name VARCHAR(20),city VARCHAR2(55))
insert into order1 values(1,'balaji','pune');
insert into order1 values(2,'ram','nashik');
insert into order1 values(3,'shivani','pune);
insert into order1 values(4,'pooja','beed');
select *from order1;

create table order2(id int,name varchar2(20),dept varchar2(20))
insert into order2  values(1,'ram','hr');
insert into order2 values(2,'vishal','manager');
insert into order2 values(3,'prem','beed');
insert into order2 values(4,'akash','latur');
select *from order2;

----iinner join query
SELECT
    order1.id,
    order1.name,
    order1.city,
    order2.name,
    order2.dept

FROM order1
INNER JOIN order2
ON order1.id = order2.id;


SELECT
    order1.id,
    order1.name,
    order1.city,
    order2.name,
    order2.dept
FROM order1
INNER JOIN order2
ON order1.id = order2.id;
