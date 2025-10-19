DELIMITER //

CREATE PROCEDURE AjouterSeanceHistorique(
    IN p_Id_Utilisateur INT,
    IN p_Id_Seance INT
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Utilisateur
        WHERE Id_Utilisateur = p_Id_Utilisateur
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Utilisateur non trouvé';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM Seance
        WHERE Id_Seance = p_Id_Seance
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Séance non trouvée';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM historique_seance
        WHERE Id_Utilisateur = p_Id_Utilisateur
          AND Id_Seance = p_Id_Seance
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Séance déjà ajoutée dans l’historique';
    END IF;

    INSERT INTO historique_seance (Id_Utilisateur, Id_Seance)
    VALUES (p_Id_Utilisateur, p_Id_Seance);

END;
//

DELIMITER ;
