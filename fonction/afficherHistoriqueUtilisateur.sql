

DELIMITER //

CREATE PROCEDURE AfficherHistoriqueUtilisateur(
    IN p_Id_Utilisateur INT
)
BEGIN
    -- Vérifier si l'utilisateur existe
    IF NOT EXISTS (
        SELECT 1
        FROM Utilisateur
        WHERE Id_Utilisateur = p_Id_Utilisateur
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Utilisateur non trouvé';
    END IF;

    -- Sélectionner et afficher l'historique complet
    SELECT 
        h.ID_historique AS ID_Historique,
        u.Nom AS Nom_Utilisateur,
        u.Prenom AS Prenom_Utilisateur,
        s.Id_Seance AS ID_Seance,
        s.Type_seance AS Type_Seance
    FROM 
        historique_seance h
    INNER JOIN 
        Utilisateur u ON h.Id_Utilisateur = u.Id_Utilisateur
    INNER JOIN 
        Seance s ON h.Id_Seance = s.Id_Seance
    WHERE 
        h.Id_Utilisateur = p_Id_Utilisateur
    ORDER BY 
        h.ID_historique ASC;
END;
//

DELIMITER ;
