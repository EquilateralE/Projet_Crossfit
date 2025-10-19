DELIMITER $$

CREATE PROCEDURE AfficherActivites()
BEGIN
    SELECT 
        Nom_activité AS Nom,
        Description,
        Lien_video AS LienVideo
    FROM 
        activité;
END $$

DELIMITER ;

CALL AfficherActivites();
