DROP PROCEDURE IF EXISTS SP_GetLeverancierByProductId;

DELIMITER $$
CREATE PROCEDURE SP_GetLeverancierByProductId(IN p_product_id INT)
BEGIN
    SELECT
        P.Id AS ProductId,
        P.Naam AS ProductNaam,
        L.Naam AS LeverancierNaam,
        L.ContactPersoon,
        L.LeverancierNummer,
        L.Mobiel,
        C.Straat,
        C.Huisnummer,
        C.Postcode,
        C.Stad
    FROM Product AS P
    INNER JOIN ProductPerLeverancier AS PL ON PL.ProductId = P.Id
    INNER JOIN Leverancier AS L ON L.Id = PL.LeverancierId
    LEFT JOIN Contact AS C ON C.Id = L.ContactId
    WHERE P.Id = p_product_id
      AND EXISTS (SELECT 1 FROM ProductPerAllergeen AS PA WHERE PA.ProductId = P.Id)
    ORDER BY PL.DatumLevering DESC, PL.Id DESC
    LIMIT 1;
END$$
DELIMITER ;
