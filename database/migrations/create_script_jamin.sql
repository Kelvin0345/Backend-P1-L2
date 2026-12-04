USE `laravel`;

-- **********************************************************************************
-- Versiebeheer & Opschonen (Drop tabellen in omgekeerde volgorde vanwege Foreign Keys)
-- **********************************************************************************
DROP TABLE IF EXISTS ProductPerLeverancier;
DROP TABLE IF EXISTS ProductPerAllergeen;
DROP TABLE IF EXISTS Magazijn;
DROP TABLE IF EXISTS Leverancier;
DROP TABLE IF EXISTS Contact;
DROP TABLE IF EXISTS Allergeen;
DROP TABLE IF EXISTS Product;


-- **********************************************************************************
-- 1. Hoofdtabellen aanmaken & vullen
-- **********************************************************************************

-- Stap 02: Tabel Product aanmaken
CREATE TABLE IF NOT EXISTS Product
(
     Id                     TINYINT      UNSIGNED    NOT NULL    AUTO_INCREMENT
    ,Naam                   VARCHAR(50)              NOT NULL
    ,Barcode                VARCHAR(20)              NOT NULL
    ,IsActief               BIT                      NOT NULL    DEFAULT 1
    ,Opmerking            VARCHAR(250)                 NULL    DEFAULT NULL
    ,DatumAangemaakt        DateTime(6)              NOT NULL
    ,DatumGewijzigd         DateTime(6)              NOT NULL

    ,CONSTRAINT PK_Product_Id PRIMARY KEY (Id)
) ENGINE=InnoDB;

-- Stap 03: Data toevoegen aan Product
INSERT INTO Product
(
     Id
    ,Naam
    ,Barcode
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     (1, 'Mintnopjes', '8719587231278', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(2, 'Schoolkrijt', '8719587326713', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(3, 'Honingdrop', '8719587327836', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(4, 'Zure Beren', '8719587321441', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(5, 'Cola Flesjes', '8719587321237', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(6, 'Turtles', '8719587322245', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(7, 'Witte Muizen', '8719587328256', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(8, 'Reuzen Slangen', '8719587325641', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(9, 'Zoute Rijen', '8719587322739', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(10, 'Winegums', '8719587327527', 0, NULL, SYSDATE(6), SYSDATE(6))
    ,(11, 'Drop Munten', '8719587322345', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(12, 'Kruis Drop', '8719587322265', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(13, 'Zoute Ruitjes', '8719587323256', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(14, 'Drop ninjaâ€™s', '8719587323277', 1, NULL, SYSDATE(6), SYSDATE(6));


-- Stap 06: Tabel Allergeen aanmaken
CREATE TABLE IF NOT EXISTS Allergeen
(
     Id                  TINYINT      UNSIGNED    NOT NULL    AUTO_INCREMENT
    ,Naam                VARCHAR(50)              NOT NULL
    ,Omschrijving        VARCHAR(250)             NOT NULL
    ,IsActief            BIT                      NOT NULL    DEFAULT 1
    ,Opmerking         VARCHAR(250)                 NULL    DEFAULT NULL
    ,DatumAangemaakt     DateTime(6)              NOT NULL
    ,DatumGewijzigd      DateTime(6)              NOT NULL

    ,CONSTRAINT PK_Allergeen_Id PRIMARY KEY (Id)
) ENGINE=InnoDB;

-- Stap 07: Data toevoegen aan Allergeen
INSERT INTO Allergeen
(
     Id
    ,Naam
    ,Omschrijving
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     (1, 'Gluten', 'Dit product bevat gluten', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(2, 'Gelatine', 'Dit product bevat gelatine', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(3, 'AZO-Kleurstof', 'Dit product bevat AZO-kleurstoffen', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(4, 'Lactose', 'Dit product bevat lactose', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(5, 'Soja', 'Dit product bevat soja', 1, NULL, SYSDATE(6), SYSDATE(6));


-- Contact moet bestaan voordat Leverancier de foreign key kan aanmaken.
CREATE TABLE Contact (
    Id INT NOT NULL PRIMARY KEY,
    Straat VARCHAR(100) NOT NULL,
    Huisnummer INT NOT NULL,
    Postcode VARCHAR(10) NOT NULL,
    Stad VARCHAR(100) NOT NULL,
    IsActief BIT NOT NULL DEFAULT 1,
    Opmerking VARCHAR(250) NULL,
    DatumAangemaakt DATETIME(6) NOT NULL,
    DatumGewijzigd DATETIME(6) NOT NULL
) ENGINE=InnoDB;

INSERT INTO Contact (Id, Straat, Huisnummer, Postcode, Stad, IsActief, Opmerking, DatumAangemaakt, DatumGewijzigd)
VALUES
(1, 'Van Gilslaan', 34, '1045CB', 'Hilvarenbeek', 1, NULL, SYSDATE(6), SYSDATE(6)),
(2, 'Den Dolderpad', 2, '1067RC', 'Utrecht', 1, NULL, SYSDATE(6), SYSDATE(6)),
(3, 'Fredo Raalteweg', 257, '1236OP', 'Nijmegen', 1, NULL, SYSDATE(6), SYSDATE(6)),
(4, 'Bertrand Russellhof', 21, '2034AP', 'Den Haag', 1, NULL, SYSDATE(6), SYSDATE(6)),
(5, 'Leon van Bonstraat', 213, '145XC', 'Lunteren', 1, NULL, SYSDATE(6), SYSDATE(6)),
(6, 'Bea van Lingenlaan', 234, '2197FG', 'Sint Pancras', 1, NULL, SYSDATE(6), SYSDATE(6));

-- Stap 10: Tabel Leverancier aanmaken
CREATE TABLE IF NOT EXISTS Leverancier
(
     Id                  TINYINT      UNSIGNED    NOT NULL    AUTO_INCREMENT
    ,Naam                VARCHAR(50)              NOT NULL
    ,ContactPersoon      VARCHAR(50)              NOT NULL
    ,LeverancierNummer   VARCHAR(20)              NOT NULL
    ,Mobiel              VARCHAR(20)              NOT NULL
    ,ContactId           INT                          NULL
    ,IsActief            BIT                      NOT NULL    DEFAULT 1
    ,Opmerking         VARCHAR(250)                 NULL    DEFAULT NULL
    ,DatumAangemaakt     DateTime(6)              NOT NULL
    ,DatumGewijzigd      DateTime(6)              NOT NULL

    ,CONSTRAINT PK_Leverancier_Id PRIMARY KEY (Id)

        ,CONSTRAINT FK_Leverancier_Contact
        FOREIGN KEY (ContactId)
        REFERENCES Contact(Id)

) ENGINE=InnoDB;

-- Stap 11: Data toevoegen aan Leverancier
INSERT INTO Leverancier
(
     Id
    ,Naam
    ,ContactPersoon
    ,LeverancierNummer
    ,Mobiel
    ,ContactId
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     (1, 'Venco', 'Bert van Linge', 'L1029384719', '06-28493827', 1, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(2, 'Astra Sweets', 'Jasper del Monte', 'L1029284315', '06-39398734', 2, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(3, 'Haribo', 'Sven Stalman', 'L1029324748', '06-24383291', 3, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(4, 'Basset', 'Joyce Stelterberg', 'L1023845773', '06-48293823', 4, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(5, 'De Bron', 'Remco Veenstra', 'L1023857736', '06-34291234', 5, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(6, 'Quality Street', 'Johan Nooij', 'L1029234586', '06-23458456', 6, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(7, 'Hom Ken Food', 'Hom Ken', 'L1029234599', '06-23458477', NULL, 1, NULL, SYSDATE(6), SYSDATE(6));

-- **********************************************************************************
-- 2. Tabellen met afhankelijkheden (Foreign Keys) aanmaken & vullen
-- **********************************************************************************

-- Stap 04: Tabel Magazijn aanmaken
CREATE TABLE IF NOT EXISTS Magazijn
(
     Id                             TINYINT      UNSIGNED    NOT NULL    AUTO_INCREMENT
    ,ProductId                      TINYINT      UNSIGNED    NOT NULL
    ,VerpakkingsEenheidInKilogram   DECIMAL(4,1)             NOT NULL
    ,AantalAanwezig                 SMALLINT     UNSIGNED        NULL
    ,IsActief                       BIT                      NOT NULL    DEFAULT 1
    ,Opmerking                    VARCHAR(250)                 NULL    DEFAULT NULL
    ,DatumAangemaakt                DateTime(6)              NOT NULL
    ,DatumGewijzigd                 DateTime(6)              NOT NULL

    ,CONSTRAINT PK_Magazijn_Id PRIMARY KEY (Id)
    ,CONSTRAINT FK_Magazijn_ProductId FOREIGN KEY (ProductId) REFERENCES Product(Id)
) ENGINE=InnoDB;

-- Stap 05: Data toevoegen aan Magazijn
INSERT INTO Magazijn
(
     Id
    ,ProductId
    ,VerpakkingsEenheidInKilogram
    ,AantalAanwezig
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     (1, 1, 5.0, 453, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(2, 2, 2.5, 400, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(3, 3, 5.0, 1, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(4, 4, 1.0, 800, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(5, 5, 3.0, 234, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(6, 6, 2.0, 345, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(7, 7, 1.0, 795, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(8, 8, 10.0, 233, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(9, 9, 2.5, 123, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(10, 10, 3.0, NULL, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(11, 11, 2.0, 367, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(12, 12, 1.0, 467, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(13, 13, 5.0, 20, 1, NULL, SYSDATE(6), SYSDATE(6));


-- Stap 08: Tabel ProductPerAllergeen aanmaken
CREATE TABLE IF NOT EXISTS ProductPerAllergeen
(
     Id                  TINYINT      UNSIGNED    NOT NULL    AUTO_INCREMENT
    ,ProductId           TINYINT      UNSIGNED    NOT NULL
    ,AllergeenId         TINYINT      UNSIGNED    NOT NULL
    ,IsActief            BIT                      NOT NULL    DEFAULT 1
    ,Opmerking         VARCHAR(250)                 NULL    DEFAULT NULL
    ,DatumAangemaakt     DateTime(6)              NOT NULL
    ,DatumGewijzigd      DateTime(6)              NOT NULL

    ,CONSTRAINT PK_ProductPerAllergeen_Id PRIMARY KEY (Id)
    ,CONSTRAINT FK_ProductPerAllergeen_ProductId FOREIGN KEY (ProductId) REFERENCES Product(Id)
    ,CONSTRAINT FK_ProductPerAllergeen_AllergeenId FOREIGN KEY (AllergeenId) REFERENCES Allergeen(Id)
) ENGINE=InnoDB;

-- Stap 09: Data toevoegen aan ProductPerAllergeen
INSERT INTO ProductPerAllergeen
(
     Id
    ,ProductId
    ,AllergeenId
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     (1, 1, 2, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(2, 1, 1, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(3, 1, 3, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(4, 3, 4, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(5, 6, 5, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(6, 9, 2, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(7, 9, 5, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(8, 10, 2, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(9, 12, 4, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(10, 13, 1, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(11, 13, 4, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(12, 13, 5, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(13, 14, 5, 1, NULL, SYSDATE(6), SYSDATE(6));


-- Stap 12: Tabel ProductPerLeverancier aanmaken
CREATE TABLE IF NOT EXISTS ProductPerLeverancier
(
     Id                             TINYINT      UNSIGNED    NOT NULL    AUTO_INCREMENT
    ,LeverancierId                  TINYINT      UNSIGNED    NOT NULL
    ,ProductId                      TINYINT      UNSIGNED    NOT NULL
    ,DatumLevering                  DATE                     NOT NULL
    ,Aantal                         INT          UNSIGNED    NOT NULL
    ,DatumEerstVolgendeLevering     DATE                      NULL    DEFAULT NULL
    ,IsActief                       BIT                      NOT NULL    DEFAULT 1
    ,Opmerking                    VARCHAR(250)                 NULL    DEFAULT NULL
    ,DatumAangemaakt                DateTime(6)              NOT NULL
    ,DatumGewijzigd                 DateTime(6)              NOT NULL

    ,CONSTRAINT PK_ProductPerLeverancier_Id PRIMARY KEY (Id)
    ,CONSTRAINT FK_ProductPerLeverancier_LeverancierId FOREIGN KEY (LeverancierId) REFERENCES Leverancier(Id)
    ,CONSTRAINT FK_ProductPerLeverancier_ProductId FOREIGN KEY (ProductId) REFERENCES Product(Id)
) ENGINE=InnoDB;


-- Step: 13
-- Goal: Fill table ProductPerLeverancier with data
-- **********************************************************************************
-- Version      Date:                Author:                     Description:
-- *******      **********           ****************            ******************
-- 01           10-09-2026           Kelvin                      New
-- **********************************************************************************/

INSERT INTO ProductPerLeverancier
(
     Id
    ,LeverancierId
    ,ProductId
    ,DatumLevering
    ,Aantal
    ,DatumEerstVolgendeLevering
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     (1, 1, 1, '2023-04-09', 23, '2023-04-16', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(2, 1, 1, '2023-04-18', 21, '2023-04-25', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(3, 1, 2, '2023-04-09', 12, '2023-04-16', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(4, 1, 3, '2023-04-10', 11, '2023-04-17', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(5, 2, 4, '2023-04-14', 16, '2023-04-21', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(6, 2, 4, '2023-04-21', 23, '2023-04-28', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(7, 2, 5, '2023-04-14', 45, '2023-04-21', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(8, 2, 6, '2023-04-14', 30, '2023-04-21', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(9, 3, 7, '2023-04-12', 12, '2023-04-19', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(10, 3, 7, '2023-04-19', 23, '2023-04-26', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(11, 3, 8, '2023-04-10', 12, '2023-04-17', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(12, 3, 9, '2023-04-11', 1, '2023-04-18', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(13, 4, 10, '2023-04-16', 24, '2023-04-30', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(14, 5, 11, '2023-04-10', 47, '2023-04-17', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(15, 5, 11, '2023-04-19', 60, '2023-04-26', 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(16, 5, 12, '2023-04-11', 45, NULL, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(17, 5, 13, '2023-04-12', 23, NULL, 1, NULL, SYSDATE(6), SYSDATE(6))
    ,(18, 7, 14, '2023-04-14', 20, NULL, 1, NULL, SYSDATE(6), SYSDATE(6));
    
    


