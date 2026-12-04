<x-app-layout>
    <x-slot name="header"><h2 class="font-semibold text-xl">Overzicht Allergenen</h2></x-slot>
    <div class="max-w-5xl mx-auto py-8 px-4">
        <form method="GET" action="{{ route('allergenen.overzicht') }}" class="mb-6 flex flex-wrap items-end gap-3">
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
        <div class="overflow-x-auto bg-white">
            <table class="w-full border-collapse border border-gray-400 text-left">
                <thead><tr><th class="border border-gray-400 p-3">Naam product</th><th class="border border-gray-400 p-3">Naam allergeen</th><th class="border border-gray-400 p-3">Omschrijving</th><th class="border border-gray-400 p-3">Aantal aanwezig</th><th class="border border-gray-400 p-3">Info</th></tr></thead>
                <tbody>
                    @forelse ($producten as $product)
                        <tr class="border-b">
                            <td class="border border-gray-400 p-3">{{ $product->NaamProduct }}</td>
                            <td class="border border-gray-400 p-3">{{ $product->NaamAllergeen }}</td>
                            <td class="border border-gray-400 p-3">{{ $product->Omschrijving }}</td>
                            <td class="border border-gray-400 p-3">{{ $product->AantalAanwezig ?? '0' }}</td>
                            <td class="border border-gray-400 p-3 text-center"><a class="text-indigo-600 underline" aria-label="Leverancier van {{ $product->NaamProduct }}" href="{{ route('allergenen.leverancier', array_merge(['productId' => $product->ProductId], request()->only('allergeen_id', 'page'))) }}">?</a></td>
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
