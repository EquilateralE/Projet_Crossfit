DROP PROCEDURE IF EXISTS AfficherAvis_caoch-utilisateur_date;


DELIMITER $$

CREATE PROCEDURE AfficherAvis_caoch-utilisateur_date()
BEGIN
    SELECT 
         CONCAT(C.Nom, ' ', C.Prenom) AS Coach,
        A.Description AS Avis,
         CONCAT(U.Nom, ' ', U.Prenom) AS Utilisateur,
        A.Avis_Date AS Date de avis 
    FROM utilisateur AS U 
    INNER JOIN coach AS C ON U.id.utilisateur = C.id.Utilisateur
    INNER JOIN avis AS A ON C.id.caoch = A.id.caoch

ORDER BY A.Avis_Date DESC;
        
END$$

DELIMITER ;

CALL AfficherAvis_caoch-utilisateur_date;



CREATE TABLE avis (
    ID_Avis INT AUTO_INCREMENT,      
    Description TEXT NOT NULL,   
    ID_Utilisateur INT NOT NULL,    
    ID_Coach INT NOT NULL,          
    Avis_Date DATE NOT NULL,        
    PRIMARY KEY(ID_Avis),           
    FOREIGN KEY(ID_Utilisateur) REFERENCES Utilisateur(Id_Utilisateur),  
    FOREIGN KEY(ID_Coach ) REFERENCES Utilisateur(Id_Coach) 
); 
