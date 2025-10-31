declare
cursor student_cursor is
select s_id,s_name,c_id,total_marks from student;

v_s_id student.s_id%type;
v_s_name student.s_name%type;
v_c_id student.c_id%type;
v_total_marks student.total_marks%type;
v_avg_mark number;

begin

for student_rec in student_cursor loop
select avg(total_marks) into v_avg_mark from student where student.c_id=student_rec.c_id;
if student_rec.total_marks>v_avg_mark then
dbms_output.put_line('Student ID : '||student_rec.s_id||
'Student name: '||student_rec.s_name||
'Course ID: '||student_rec.c_id||
'Total marks: '||student_rec.total_marks);
end if;
end loop;

exception
when no_data_found then
dbms_output.put_line('No data found');
when others then
dbms_output.put_line('Error!');
end;
