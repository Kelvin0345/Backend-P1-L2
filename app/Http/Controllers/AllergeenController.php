<?php

namespace App\Http\Controllers;

use App\Models\AllergeenModel;
use App\Support\AllergenenPaginator;
use Illuminate\Http\Request;
use Illuminate\Pagination\LengthAwarePaginator;

class AllergeenController extends Controller
{
    public function __construct(private readonly AllergeenModel $allergenen)
    {
    }

    public function index(Request $request)
    {
        $validated = $request->validate([
            'allergeen_id' => ['nullable', 'integer', 'min:1'],
        ]);

        $allergeenId = isset($validated['allergeen_id']) ? (int) $validated['allergeen_id'] : null;
        $keuzes = $this->allergenen->alleAllergenen();

        if ($allergeenId !== null && ! in_array($allergeenId, array_map(fn ($item) => (int) $item->Id, $keuzes), true)) {
            return back()->withErrors(['allergeen_id' => 'Kies een bestaand allergeen.']);
        }

        $producten = $this->allergenen->productenMetAllergenen($allergeenId);
        $pagina = LengthAwarePaginator::resolveCurrentPage();
        $overzicht = AllergenenPaginator::paginate($producten, $pagina, $request->url(), $request->query());

        return view('allergenen.overzicht', [
            'allergenen' => $keuzes,
            'allergeenId' => $allergeenId,
            'producten' => $overzicht,
        ]);
    }

    public function leverancier(int $productId)
    {
        $leverancier = $this->allergenen->leverancierVanProduct($productId);
        abort_if($leverancier === null, 404, 'Geen leverancier voor dit product gevonden.');

        return view('allergenen.leverancier', ['leverancier' => $leverancier]);
    }

    public function product(int $id)
    {
        $allergenen = $this->allergenen->sp_GetAllergeenById($id);
        abort_if($allergenen === [], 404, 'Product niet gevonden.');

        return view('allergenen.index', ['allergenen' => $allergenen]);
    }
}
