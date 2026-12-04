<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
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
    }

    public function down(): void
    {
        DB::unprepared('DROP PROCEDURE IF EXISTS SP_GetAllAllergenen');
    }
};
