create table staff(id number(10) primary key,name VARCHAR2(100));
create or replace PROCEDURE "INSERTSTAFF"
(id IN NUMBER,name IN VARCHAR2)
is
begin 
insert into staff values(id,name);
insertstaff (1,'rahul');
dbms_output.put_line("record inserted successsfully');
end;

begin 

INSERTSTAFF (3,'mansi');
INSERTSTAFF (4,'priya');
INSERTSTAFF (5,'bala');
dbms_output.put_line('Record inserted successsfully');
end;
exec insertstaff(6,'ganesh');
select * from staff;
--- insert a new colum
ALTER TABLE STAFF
ADD CITY VARCHAR2(50);

---ADD ANEW COLUM DATA
UPDATE STAFF SET CITY='PUNE' WHERE ID=1;
UPDATE STAFF SET CITY='NASHIK' WHERE ID=2;
UPDATE STAFF SET CITY='MUMBAI'WHERE ID=3;
UPDATE STAFF SET CITY='NAGPAUR'WHERE ID=4;
UPDATE STAFF SET CITY='NAGAR'WHERE ID=5;
UPDATE STAFF SET CITY='BEED' WHERE ID=6;
---DELETE A ROW DATA
DROP PROCEDURE STAFF;


----oracle function example
create or replace function adder(n1 in number,n2 in number)
return number
is n3 number(8);
begin
n3:=n1+n2;
return n3;
end;

--- call the function


DECLARE    
   n3 number(2);    
BEGIN    
   n3 :=adder(11,22);    
   dbms_output.put_line('Addition is: ' || n3);    
END;    


DECLARE  

   a number;  
   b number;  
   c number;  
FUNCTION findMax(x IN number, y IN number)   
RETURN number  
IS  
    z number;  
BEGIN  
   IF x > y THEN  
      z:= x;  
   ELSE  
      Z:= y;  
   END IF;  
  
   RETURN z;  
END;   
BEGIN  
   a:= 23;  
   b:= 45;  
  
   c := findMax(a, b);  
   dbms_output.put_line(' Maximum of (23,45): ' || c);  
END;  
/  

