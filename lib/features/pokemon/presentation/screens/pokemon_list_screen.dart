import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex_app/features/domain/entities/pokemon_enitity.dart';
import 'package:pokedex_app/features/pokemon/presentation/provider/pokemon_provider.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/loading_widget.dart';
import 'package:pokedex_app/features/pokemon/presentation/widgets/pokemon_card.dart';
import 'package:pokedex_app/features/shared/widgets/sort_options.dart';
import 'package:pokedex_app/features/shared/widgets/type_filter.dart';

//ref.watch( )
//revisa los cambios
//state no recibe cosas
//los lee
class PokemonListScreen extends ConsumerStatefulWidget {
  const PokemonListScreen({super.key});

  @override
  ConsumerState<PokemonListScreen> createState() => _PokemonListrScreenState();
}

class _PokemonListrScreenState extends ConsumerState<PokemonListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Aquí podrías llamar a un método para cargar los pokemones si es necesario
      getPokemonList();
    });

    // Aquí podrías llamar a un método para cargar los pokemones si es necesario
    // ref.read(pokemonProvider.notifier).getPokemonList();
  }

  Future<void> getPokemonList() async {
    await ref.read(pokemonProvider.notifier).getPokemonList();
    final pokemonList = ref.read(pokemonProvider).pokemons;
    debugPrint(' ${pokemonList}');
    // Aquí podrías manejar el resultado o actualizar el estado si es necesario
    // setState(() {});
  }

  Future<void> _refreshPokemons() async {
    // Aquí podrías llamar al método para refrescar la lista de pokemones
    ref.read(pokemonProvider.notifier).getPokemonList();
  }

  final TextEditingController _searchController = TextEditingController();
  final List<PokemonEnitity> pokemonList = [
    PokemonEnitity(
      id: '001',
      name: 'Bulbasour',
      types: ['hoja', 'Venenoso'],
      image: 'assets/pokemons/bulbasour.png',
    ),
    PokemonEnitity(
      id: '002',
      name: 'Charizard',
      types: ['Fuego', 'Volador'],
      image: 'assets/pokemons/charizard.png',
    ),
    PokemonEnitity(
      id: '003',
      name: 'Pikachu',
      types: [
        'Electrico',
      ],
      image: 'assets/pokemons/pikachu.png',
    ),
    PokemonEnitity(
      id: '004',
      name: 'Squirtle',
      types: [
        'Agua',
      ],
      image: 'assets/pokemons/squirtle.png',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final pokemonState = ref.watch(pokemonProvider);
    return Scaffold(
        backgroundColor: Colors.grey[100],
        body: SafeArea(
            child: Column(children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                  hintText: 'Buscar Pokemon...',
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: const Row(
              children: [
                Expanded(
                  child: SizedBox(
                    child: TypeFilter(),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    child: SortOptions(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Builder(builder: (context) {
              //estado de carga
              if (pokemonState.isLoading && pokemonState.pokemons.isEmpty) {
                return const LoadingWidget();
              }
              //determinar como se muestra la data
              List<dynamic> displayList = [];
              displayList = pokemonState.pokemons;
              //logica para mostrar el listado
              if (displayList.isEmpty && !pokemonState.isLoading) {
                return const Center(
                  child: Text('No hay pokemons disponibles'),
                );
              }
              return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount:
                      displayList.length + (pokemonState.isLoadingMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    final pokemon = displayList[index];
                    return PokemonCard(
                      pokemon: pokemon,
                    );
                  });
            }),
          )
          //SizedBox(height: 30),
        ])));
  }

  @override

  // TODO: implement ==
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
