<?php

namespace App\Support;

use Illuminate\Pagination\LengthAwarePaginator;

class AllergenenPaginator
{
    public static function paginate(array $producten, int $pagina, string $url, array $query = []): LengthAwarePaginator
    {
        $pagina = max(1, $pagina);

        return new LengthAwarePaginator(
            array_slice($producten, ($pagina - 1) * 4, 4),
            count($producten),
            4,
            $pagina,
            ['path' => $url, 'query' => $query]
        );
    }
}
