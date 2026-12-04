<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

class AllergeenModel extends Model
{
    public function alleAllergenen(): array
    {
        return DB::select('CALL SP_GetAllergenen()');
    }

    public function productenMetAllergenen(?int $allergeenId): array
    {
        return DB::select('CALL SP_GetAllAllergenen(?)', [$allergeenId]);
    }

    public function leverancierVanProduct(int $productId): ?object
    {
        return DB::select('CALL SP_GetLeverancierByProductId(?)', [$productId])[0] ?? null;
    }

    public function sp_GetAllergeenById(int $id): array
    {
        return DB::select('CALL SP_GetAllergeenById(?)', [$id]);
    }
}
