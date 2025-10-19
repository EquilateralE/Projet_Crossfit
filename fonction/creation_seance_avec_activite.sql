DROP PROCEDURE IF EXISTS seance_aleatoire;
DELIMITER $$

CREATE PROCEDURE seance_aleatoire(
    IN input_typeseance VARCHAR(255)
)
BEGIN
    -- Déclaration des variables locales
    DECLARE compteur INT DEFAULT 0;
    DECLARE repetitions INT;
    DECLARE id_seance INT;

    -- Insérer une séance dans la table seance
    INSERT INTO seance (Type_seance)
    VALUES (input_typeseance);

    -- Récupérer l'ID de la séance insérée
    SET id_seance = LAST_INSERT_ID();

    -- Génération d'un nombre aléatoire de répétitions entre 1 et 10
    SET repetitions = FLOOR(RAND() * 10) + 1;

    -- Boucle pour insérer plusieurs lignes
    WHILE compteur < repetitions DO
        INSERT INTO planning (Id_Activité, id_seance)
        VALUES (FLOOR(RAND() * 20) + 1, id_seance);

        -- Incrémenter le compteur
        SET compteur = compteur + 1;
    END WHILE;
END $$

DELIMITER ;
