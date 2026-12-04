<?php

use App\Support\AllergenenPaginator;

test('het overzicht toont maximaal vier records op de eerste pagina', function () {
    $pagina = AllergenenPaginator::paginate(range(1, 9), 1, '/allergenen');

    expect($pagina->items())->toBe([1, 2, 3, 4])
        ->and($pagina->total())->toBe(9)
        ->and($pagina->lastPage())->toBe(3);
});

test('de volgende pagina bewaart de allergeenfilter in de paginalink', function () {
    $pagina = AllergenenPaginator::paginate(range(1, 9), 2, '/allergenen', ['allergeen_id' => '5']);

    expect($pagina->items())->toBe([5, 6, 7, 8])
        ->and($pagina->url(3))->toContain('allergeen_id=5');
});
