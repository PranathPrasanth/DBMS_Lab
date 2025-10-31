create or replace procedure above_average_marks
as begin
dbms_output.put_line('Above average students');
for rec in(select s.stud_name,s.total_marks,s.city from student s where s.total_marks>(select avg(s2.total_marks) from student s2 where s2.city=s.city) order by s.total_marks desc) 
loop
dbms_output.put_line('Name : '||rec.stud_name||' ,total marks: '||rec.total_marks||' ,City: '||rec.city);
end loop;
end;