<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasColumn('Contact', 'IsActief')) {
            Schema::table('Contact', function (Blueprint $table) {
                $table->boolean('IsActief')->default(true);
                $table->string('Opmerking', 250)->nullable();
                $table->dateTime('DatumAangemaakt', 6)->nullable();
                $table->dateTime('DatumGewijzigd', 6)->nullable();
            });
        }

        DB::statement('ALTER TABLE Leverancier MODIFY ContactId INT NULL');

        if (! DB::table('Product')->where('Id', 14)->exists()) {
            DB::table('Product')->insert([
                'Id' => 14, 'Naam' => 'Drop ninja’s', 'Barcode' => '8719587323277',
                'IsActief' => 1, 'DatumAangemaakt' => now(), 'DatumGewijzigd' => now(),
            ]);
        }
        if (! DB::table('Leverancier')->where('Id', 7)->exists()) {
            DB::table('Leverancier')->insert([
                'Id' => 7, 'Naam' => 'Hom Ken Food', 'ContactPersoon' => 'Hom Ken',
                'LeverancierNummer' => 'L1029234599', 'Mobiel' => '06-23458477',
                'ContactId' => null, 'IsActief' => 1,
                'DatumAangemaakt' => now(), 'DatumGewijzigd' => now(),
            ]);
        }
        if (! DB::table('ProductPerAllergeen')->where('ProductId', 14)->where('AllergeenId', 5)->exists()) {
            DB::table('ProductPerAllergeen')->insert([
                'ProductId' => 14, 'AllergeenId' => 5, 'IsActief' => 1,
                'DatumAangemaakt' => now(), 'DatumGewijzigd' => now(),
            ]);
        }
        if (! DB::table('ProductPerLeverancier')->where('ProductId', 14)->where('LeverancierId', 7)->exists()) {
            DB::table('ProductPerLeverancier')->insert([
                'LeverancierId' => 7, 'ProductId' => 14, 'DatumLevering' => '2023-04-14',
                'Aantal' => 20, 'IsActief' => 1,
                'DatumAangemaakt' => now(), 'DatumGewijzigd' => now(),
            ]);
        }

        DB::unprepared('DROP PROCEDURE IF EXISTS SP_GetAllergenen');
        DB::unprepared('CREATE PROCEDURE SP_GetAllergenen() BEGIN SELECT Id, Naam FROM Allergeen WHERE IsActief = 1 ORDER BY Naam ASC; END');

        DB::unprepared('DROP PROCEDURE IF EXISTS SP_GetAllAllergenen');
        DB::unprepared('CREATE PROCEDURE SP_GetAllAllergenen(IN p_allergeen_id INT) BEGIN
            SELECT P.Id AS ProductId, P.Naam AS NaamProduct,
                   A.Naam AS NaamAllergeen, A.Omschrijving, M.AantalAanwezig
            FROM Product P
            JOIN ProductPerAllergeen PA ON PA.ProductId = P.Id
            JOIN Allergeen A ON A.Id = PA.AllergeenId
            LEFT JOIN Magazijn M ON M.ProductId = P.Id
            WHERE (p_allergeen_id IS NULL OR A.Id = p_allergeen_id)
              AND P.IsActief = 1 AND PA.IsActief = 1 AND A.IsActief = 1
            ORDER BY NaamProduct ASC, NaamAllergeen ASC;
        END');

        DB::unprepared('DROP PROCEDURE IF EXISTS SP_GetLeverancierByProductId');
        DB::unprepared('CREATE PROCEDURE SP_GetLeverancierByProductId(IN p_product_id INT) BEGIN
            SELECT P.Id AS ProductId, P.Naam AS ProductNaam, L.Naam AS LeverancierNaam,
                   L.ContactPersoon, L.LeverancierNummer, L.Mobiel,
                   C.Straat, C.Huisnummer, C.Postcode, C.Stad
            FROM Product P
            JOIN ProductPerLeverancier PL ON PL.ProductId = P.Id
            JOIN Leverancier L ON L.Id = PL.LeverancierId
            LEFT JOIN Contact C ON C.Id = L.ContactId
            WHERE P.Id = p_product_id
              AND EXISTS (SELECT 1 FROM ProductPerAllergeen PA WHERE PA.ProductId = P.Id)
            ORDER BY PL.DatumLevering DESC, PL.Id DESC
            LIMIT 1;
        END');
    }

    public function down(): void
    {
        DB::unprepared('DROP PROCEDURE IF EXISTS SP_GetLeverancierByProductId');
        DB::unprepared('DROP PROCEDURE IF EXISTS SP_GetAllAllergenen');
        DB::unprepared('DROP PROCEDURE IF EXISTS SP_GetAllergenen');
    }
};
