DROP PROCEDURE IF EXISTS AjouterActivité;

DELIMITER $$

CREATE PROCEDURE AjouterActivité (
    IN p_Nom_activité VARCHAR(255),
    IN p_Description TEXT,
    IN p_Lien_video VARCHAR(255),
    IN p_Repetition INT
)
BEGIN
    INSERT INTO Activité (Nom_activité, Description, Lien_video, Repetition)
    VALUES (p_Nom_activité, p_Description, p_Lien_video, p_Repetition);
END$$

DELIMITER ;

CALL AjouterActivité( , , , , ,);
