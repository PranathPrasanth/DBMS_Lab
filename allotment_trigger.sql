create or replace trigger trg_over_allotment
before insert on allotment
for each row
declare
count_allotted number;
count_capacity number;

begin
select count(stud_id) into count_allotted from allotment where center_id=:new.center_id;
select capacity into count_capacity from center where center_id=:new.center_id;
if count_allotted>=count_capacity then
raise_application_error(-20001,'cannot allot anymore student');
end if;
end;
