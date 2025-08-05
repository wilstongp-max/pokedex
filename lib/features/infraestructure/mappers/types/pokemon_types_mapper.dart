import 'package:pokedex_app/features/domain/entities/types/pokemons_types_entity.dart';
import 'package:pokedex_app/features/infraestructure/mappers/types/pokemon_slot_mapper.dart';

class PokemonTypesMapper {
  static PokemonsTypesEntity fromJson(Map<String, dynamic> json) {
    return PokemonsTypesEntity(
      types: (json['types'] as List<dynamic>)
          .map((e) => PokemonSlotMapper.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  static Map<String, dynamic> toJson(PokemonsTypesEntity entity) {
    return {
      'types': entity.types.map((e) => PokemonSlotMapper.toJson(e)).toList(),
    };
  }
}
