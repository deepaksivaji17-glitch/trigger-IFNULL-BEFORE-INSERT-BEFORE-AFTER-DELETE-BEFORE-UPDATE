-- CRUD

use sjd_hospital;

select*from employees;

delimiter $$
create trigger before_insert_employees
before insert on employees
for each row
begin
set new.salary = IFNULL(new.salary,25000) ;
end $$
delimiter ;

insert into employees(e_id,name,age)
values(1,"ram",37);

select *from employees;


delimiter $$
create trigger before_update_employees
before update on employees
for each row
begin
set new.salary = old.salary * 1.10;
end $$
delimiter ;

update employees set salary = 30000 where e_id=1;

select*from employees;


delimiter $$
create trigger before_delete_employees
before delete on employees
for each row
begin
insert into expenses
values(777,old.name,old.salary);
end $$
delimiter ;

delete from employees
where e_id =1; 

select * from sjd_hospital.expenses;

delimiter $$
create trigger after_insert_employees
after insert on employees
for each row
begin
values(777,old.name,old.salary);
end $$
delimiter ;





 

