declare
cursor center_cursor is
select center_id,center_name from center;
v_allotted_student number;

begin
for center_rec in center_cursor loop
select count(stud_id) into v_allotted_student from allotment where center_rec.center_id=allotment.center_id;
dbms_output.put_line('Center: '||center_rec.center_name||', total number of students allotted: '||v_allotted_student);
end loop;
end;