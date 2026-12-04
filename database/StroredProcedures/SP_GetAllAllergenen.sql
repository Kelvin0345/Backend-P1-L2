USE `laravel`;

DROP PROCEDURE IF EXISTS SP_GetAllAllergenen;

DELIMITER $$

CREATE PROCEDURE SP_GetAllAllergenen(IN p_allergeen_id INT)
BEGIN
    SELECT
        PROD.Id AS ProductId,
        PROD.Naam AS NaamProduct,
        ALLE.Naam AS NaamAllergeen,
        ALLE.Omschrijving,
        MAG.AantalAanwezig
    FROM Product AS PROD
    INNER JOIN ProductPerAllergeen AS PRAL ON PRAL.ProductId = PROD.Id
    INNER JOIN Allergeen AS ALLE ON ALLE.Id = PRAL.AllergeenId
    LEFT JOIN Magazijn AS MAG ON MAG.ProductId = PROD.Id
    WHERE (p_allergeen_id IS NULL OR ALLE.Id = p_allergeen_id)
      AND PROD.IsActief = 1
      AND PRAL.IsActief = 1
      AND ALLE.IsActief = 1
    ORDER BY NaamProduct ASC, NaamAllergeen ASC;
END$$

DELIMITER ;

