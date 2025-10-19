DELIMITER $$

CREATE PROCEDURE nouvel_utilisateur (
    IN input_nom VARCHAR(255),
    IN input_prenom VARCHAR(255),
    IN input_email VARCHAR(255)
)
BEGIN
    -- Vérifie si l'email existe déjà
    IF EXISTS (SELECT 1 FROM utilisateur WHERE email = input_email) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Un utilisateur avec cet email existe déjà.';
    ELSE
        -- Insère le nouvel utilisateur
        INSERT INTO utilisateur (nom, prenom, email)
        VALUES (input_nom, input_prenom, input_email);
    END IF;
END $$

DELIMITER ;
