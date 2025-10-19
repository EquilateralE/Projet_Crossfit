
DROP PROCEDURE IF EXISTS AfficherActivité_repetition_10;

CREATE PROCEDURE AfficherActivité_repetition_10()
BEGIN
    SELECT 
        Nom_activité AS Activité,
        Repetition
    FROM activité
    WHERE Repetition >= 10         
    ORDER BY Repetition DESC;                     
END$$

DELIMITER ;

CALL AfficherActivité_repetition_10();
