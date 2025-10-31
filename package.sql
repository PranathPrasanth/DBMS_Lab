create or replace package package1 as
c_tax_rate constant number:=0.15;
procedure add_record(p_id in number,p_name in varchar2);
function get_value(p_id in number)
return number;
end package1;
/

create or replace package body package1 as
g_log_count number:=0;
function calculate_bonus return number is
begin
return 100;
end calculate_bonus;

procedure add_record(p_id in number,p_name in varchar2) is
begin
g_log_count:=g_log_count+1;
end add_record;

function get_value(p_id in number) return number is
begin
return 50;
end get_value;

end package1;
/