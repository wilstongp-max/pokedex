import 'package:pokedex_app/features/domain/entities/pokemon_service_entity.dart';

abstract class PokemonRepository {
  //obtenemos listado de pokemons
  Future<List<PokemonServiceEntity>> getPokemonList({
    int offset = 0,
    int limit = 20,
  });
//obtener información de pokemon específico
  Future<PokemonServiceEntity> getPokemonById(int id);
}
