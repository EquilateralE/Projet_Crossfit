DROP PROCEDURE IF EXISTS SupprimerActivité;


DELIMITER $$

CREATE PROCEDURE SupprimerActivité (
    IN p_ID_Activité INT
)
BEGIN
    DELETE FROM activité
    WHERE Id_Activité = p_ID_Activité;
END$$

DELIMITER ;


CALL SupprimerActivité(); 
