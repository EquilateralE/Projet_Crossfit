DROP PROCEDURE IF EXISTS AfficherViste_Utilisateur;

DELIMITER $$

CREATE PROCEDURE AfficherVisite_Utilisateur()
BEGIN
    SELECT 
        COUNT(CH.Id_Check_in) AS Nombre_de_visites,        
        CONCAT(U.Nom, ' ', U.Prenom) AS Utilisateur      
    FROM utilisateur AS U
    INNER JOIN check_in AS CH ON U.Id_Utilisateur = CH.Id_Utilisateur 
    GROUP BY U.Id_Utilisateur                                   
    ORDER BY Nombre_de_visites DESC;                       
END$$

DELIMITER ;


CALL CALL AfficherViste_Utilisateur(); 
