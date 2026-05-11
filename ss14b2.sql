DELIMITER //

CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
	-- Thao tác 1: Giải phóng giường cũ
	UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;

	-- Thao tác 2: Gán giường mới
	UPDATE Beds SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
END //

DELIMITER ;

drop procedure if exists TransferBed;

DELIMITER //

create procedure TransferBed(
    in p_patient_id int,
    in p_new_bed_id int
)
begin

    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction;

    update Beds
    set patient_id = null
    where patient_id = p_patient_id;

    update Beds
    set patient_id = p_patient_id
    where bed_id = p_new_bed_id;

    commit;

end //

DELIMITER ;