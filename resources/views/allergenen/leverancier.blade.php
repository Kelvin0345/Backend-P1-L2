<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl">Overzicht leverancier gegevens</h2>
    </x-slot>
    <div class="max-w-5xl mx-auto py-8 px-4">
        <div class="overflow-x-auto bg-white">
            <table class="w-full border-collapse border border-gray-400 text-left">
                <thead>
                    <tr>
                        <th class="border border-gray-400 p-3">Naam leverancier</th>
                        <th class="border border-gray-400 p-3">Contactpersoon</th>
                        <th class="border border-gray-400 p-3">Mobiel</th>
                        <th class="border border-gray-400 p-3">Stad</th>
                        <th class="border border-gray-400 p-3">Straat</th>
                        <th class="border border-gray-400 p-3">Huisnummer</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td class="border border-gray-400 p-3">
                            {{ $leverancier->LeverancierNaam }}
                        </td>
                        <td class="border border-gray-400 p-3">
                            {{ $leverancier->ContactPersoon }}
                        </td>
                        <td class="border border-gray-400 p-3">
                            {{ $leverancier->Mobiel }}
                        </td>

                        @if (empty($leverancier->Stad) && empty($leverancier->Straat) && empty($leverancier->Huisnummer))
                            <td colspan="3" class="border border-gray-400 p-3 text-center">
                                Er zijn geen adresgegevens bekend
                            </td>
                        @else
                            <td class="border border-gray-400 p-3">
                                {{ $leverancier->Stad ?? 'Onbekend' }}
                            </td>
                            <td class="border border-gray-400 p-3">
                                {{ $leverancier->Straat ?? 'Onbekend' }}
                            </td>
                            <td class="border border-gray-400 p-3">
                                {{ $leverancier->Huisnummer ?? 'Onbekend' }}
                            </td>
                        @endif
                    </tr>
                </tbody>
            </table>
        </div>
        <a class="inline-block pt-4 text-indigo-600 underline"
            href="{{ route('allergenen.overzicht', request()->only('allergeen_id', 'page')) }}">Terug naar overzicht</a>
    </div>
</x-app-layout>