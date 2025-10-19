DROP PROCEDURE IF EXISTS AfficherActivités_descri_vidéo;


DELIMITER $$

CREATE PROCEDURE AfficherActivités_descri_vidéo()
BEGIN
    SELECT 
        Nom_activité AS Activité, 
        Description, 
        Lien_video AS Vidéo
    FROM 
        activité;
END$$

DELIMITER;


CALL AfficherActivités_descri_vidéo();
