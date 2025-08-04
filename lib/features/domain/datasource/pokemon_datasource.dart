import 'package:pokedex_app/features/domain/entities/pokemon_service_entity.dart';

abstract class PokemonDataSource {
  //obtenemos listado de pokemons
  Future<List<PokemonServiceEntity>> getPokemonList({
    int offset = 0,
    int limit = 20,
  });

  Future<PokemonServiceEntity> getPokemonById(int id);
}
