
DROP PROCEDURE IF EXISTS MettreAJourActivité_desc_video;

DELIMITER $$

CREATE PROCEDURE MettreAJourActivité_desc_video (
    IN p_ID_Activité INT,
    IN p_Description VARCHAR(255),
    IN p_Lien_video VARCHAR(255)
)
BEGIN
    UPDATE Activité
    SET 
        Description = COALESCE(p_Description, Description),
        Lien_video = COALESCE(p_Lien_video, Lien_video)
    WHERE 
        Id_Activité = p_ID_Activité;
END$$

DELIMITER ;


CALL MettreAJourActivité_desc_video;(,,,)
