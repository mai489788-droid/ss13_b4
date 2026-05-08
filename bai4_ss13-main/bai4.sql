-- trigger insert

delimiter //

create trigger CheckDoctorInsert
before insert
on Appointments
for each row
begin

	if exists (
		select *
        from Appointments
        where doctor_id = NEW.doctor_id
        and appointment_date = NEW.appointment_date
        and status != 'Cancelled'
	) then
    
		signal sqlstate '45000'
        set message_text = 'Loi: Bac si da co lich hen vao khung gio nay';
        
	end if;

end //

delimiter ;



-- trigger update

delimiter //

create trigger CheckDoctorUpdate
before update
on Appointments
for each row
begin

	if exists (
		select *
        from Appointments
        where doctor_id = NEW.doctor_id
        and appointment_date = NEW.appointment_date
        and status != 'Cancelled'
        and appointment_id != OLD.appointment_id
	) then
    
		signal sqlstate '45000'
        set message_text = 'Loi: Bac si da co lich hen vao khung gio nay';
        
	end if;

end //

delimiter ;



-- test 1
-- lịch giờ trống

insert into Appointments
values
(
	301,
    1,
    2,
    '2026-08-01 08:00:00',
    'Pending'
);



-- test 2
-- trùng lịch pending

insert into Appointments
values
(
	302,
    1,
    3,
    '2026-08-01 08:00:00',
    'Pending'
);



-- test 3
-- lịch cancelled vẫn cho thêm

insert into Appointments
values
(
	303,
    2,
    4,
    '2026-08-02 09:00:00',
    'Cancelled'
);

insert into Appointments
values
(
	304,
    2,
    5,
    '2026-08-02 09:00:00',
    'Pending'
);



-- test 4
-- update trạng thái

update Appointments
set status = 'Completed'
where appointment_id = 301;