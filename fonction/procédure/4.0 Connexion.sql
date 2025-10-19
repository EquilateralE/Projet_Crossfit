DELIMITER $$

CREATE PROCEDURE connexion (
    IN input_email VARCHAR(255),
    IN input_MDP VARCHAR(255)
)
BEGIN
    IF EXISTS (SELECT 1 FROM Utilisateur WHERE Email = input_email AND MDP = MD5(input_MDP)) THEN
      	SELECT 'Utilisateur Connecté';
    ELSE
        SELECT 'Cet utilisateur n\'existe pas'; 
    END IF;
END $$

DELIMITER ;
