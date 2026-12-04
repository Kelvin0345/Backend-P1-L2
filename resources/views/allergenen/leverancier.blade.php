<x-app-layout>
    <x-slot name="header"><h2 class="font-semibold text-xl">Overzicht leverancier gegevens</h2></x-slot>
    <div class="max-w-3xl mx-auto py-8 px-4">
        <div class="bg-white rounded shadow p-6 space-y-2">
            <p><strong>Product:</strong> {{ $leverancier->ProductNaam }}</p>
            <p><strong>Leverancier:</strong> {{ $leverancier->LeverancierNaam }}</p>
            <p><strong>Contactpersoon:</strong> {{ $leverancier->ContactPersoon }}</p>
            <p><strong>Leveranciernummer:</strong> {{ $leverancier->LeverancierNummer }}</p>
            <p><strong>Mobiel:</strong> {{ $leverancier->Mobiel }}</p>
            @if ($leverancier->Straat === null)
                <p>Er zijn geen adresgegevens bekend.</p>
            @else
                <p><strong>Adres:</strong> {{ $leverancier->Straat }} {{ $leverancier->Huisnummer }}, {{ $leverancier->Postcode }} {{ $leverancier->Stad }}</p>
            @endif
            <a class="inline-block pt-4 text-indigo-600 underline" href="{{ route('allergenen.overzicht', request()->only('allergeen_id', 'page')) }}">Terug naar overzicht</a>
        </div>
    </div>
</x-app-layout>
