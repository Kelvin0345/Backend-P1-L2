<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Manager') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-xl sm:rounded-xl border-2 border-gray-900">
                <div class="p-6 text-gray-900">
                    {{ $title }}
                    <div class="overflow-x-auto p-6">
                        <table class="w-full text-left border-collapse border-2 border-gray-900">
                            <thead>
                                <tr class="border-b-2 border-gray-900 bg-gray-900 text-white">
                                    <th class="px-4 py-3.5 font-bold uppercase tracking-wider text-xs border-r border-gray-700">
                                        Naam
                                    </th>
                                    <th class="px-4 py-3.5 font-bold uppercase tracking-wider text-xs border-r border-gray-700">
                                        Contactpersoon
                                    </th>
                                    <th class="px-4 py-3.5 font-bold uppercase tracking-wider text-xs border-r border-gray-700">
                                        Leveranciernummer
                                    </th>
                                    <th class="px-4 py-3.5 font-bold uppercase tracking-wider text-xs border-r border-gray-700">
                                        Mobiel
                                    </th>
                                    
                                    <th class="px-4 py-3.5 font-bold uppercase tracking-wider text-xs text-center">
                                        Details
                                    </th>
                                </tr>
                            </thead>
                            <tbody class="divide-y-2 divide-gray-900">
                                @foreach ($allLeverancierUpdate as $leverancierItem)
                                    <tr class="odd:bg-white even:bg-amber-50/40 hover:bg-amber-100/80 transition-colors duration-150">
                                        <td class="px-4 py-3 text-gray-900 border-r-2 border-gray-900">
                                            {{ $leverancierItem->NaamLeverancier ?? '' }}
                                        </td>
                                        <td class="px-4 py-3 text-gray-900 border-r-2 border-gray-900">
                                            {{ $leverancierItem->Contactpersoon ?? '-' }}
                                        </td>
                                        <td class="px-4 py-3 text-gray-900 border-r-2 border-gray-900">
                                            {{ $leverancierItem->Leveranciernummer ?? '-' }}
                                        </td>
                                        <td class="px-4 py-3 text-gray-900 border-r-2 border-gray-900">
                                            {{ $leverancierItem->Mobiel ?? '-' }}
                                        </td>
                                        
                                        <td class="px-4 py-3 text-center align-middle">
                                            <a href="{{ route('Manager.leverancierDetails', ['id' => $leverancierItem->LeverancierId]) }}"
                                               class="inline-flex items-center justify-center w-10 h-10 rounded-lg bg-amber-300 border-2 border-gray-900 text-lg shadow-sm hover:bg-amber-400 hover:scale-110 active:scale-95 transition-all duration-150"
                                               title="Leverancier details">
                                                ✏️
                                            </a>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</x-app-layout>