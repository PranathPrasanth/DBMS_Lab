create or replace trigger trg_auto_rank
before insert or update of total_marks on student
for each row
declare
v_rank number;

begin
select count(stud_id)+1 into v_rank from student where total_marks>:new.total_marks;
:new.rank:=v_rank;
end;
