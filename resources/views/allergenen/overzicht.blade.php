<x-app-layout>
    <x-slot name="header"><h2 class="font-semibold text-xl">Overzicht Allergenen</h2></x-slot>
    <div class="max-w-5xl mx-auto py-8 px-4">
        <form method="GET" action="{{ route('allergenen.overzicht') }}" class="mb-6 flex items-end gap-3">
            <label for="allergeen_id">Allergeen
                <select id="allergeen_id" name="allergeen_id" class="block rounded border-gray-300">
                    <option value="">Alle allergenen</option>
                    @foreach ($allergenen as $allergeen)
                        <option value="{{ $allergeen->Id }}" @selected($allergeenId === (int) $allergeen->Id)>{{ $allergeen->Naam }}</option>
                    @endforeach
                </select>
            </label>
            <button type="submit" class="rounded bg-indigo-600 px-4 py-2 text-white">Maak selectie</button>
        </form>
        @error('allergeen_id') <p class="mb-4 text-red-600">{{ $message }}</p> @enderror
        <div class="overflow-x-auto bg-white rounded shadow">
            <table class="w-full text-left">
                <thead><tr class="border-b"><th class="p-3">Naam product</th><th class="p-3">Naam allergeen</th><th class="p-3">Omschrijving</th><th class="p-3">Aantal aanwezig</th><th class="p-3">Info</th></tr></thead>
                <tbody>
                    @forelse ($producten as $product)
                        <tr class="border-b">
                            <td class="p-3">{{ $product->NaamProduct }}</td>
                            <td class="p-3">{{ $product->NaamAllergeen }}</td>
                            <td class="p-3">{{ $product->Omschrijving }}</td>
                            <td class="p-3">{{ $product->AantalAanwezig ?? 'Onbekend' }}</td>
                            <td class="p-3"><a class="text-indigo-600 underline" aria-label="Leverancier van {{ $product->NaamProduct }}" href="{{ route('allergenen.leverancier', $product->ProductId) }}">?</a></td>
                        </tr>
                    @empty
                        <tr><td class="p-3" colspan="5">Geen producten met dit allergeen gevonden.</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
        <div class="mt-4">{{ $producten->links() }}</div>
    </div>
</x-app-layout>
