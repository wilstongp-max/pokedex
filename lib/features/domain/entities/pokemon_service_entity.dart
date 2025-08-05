import 'package:pokedex_app/features/domain/entities/sprites/pokemon_sprites_entity.dart';
import 'package:pokedex_app/features/domain/entities/types/pokemons_types_entity.dart';

class PokemonServiceEntity {
  final int id;
  final String name;
  final PokemonsTypesEntity types;
  final PokemonSpritesEntity sprite;

  PokemonServiceEntity(
      {required this.id,
      required this.name,
      required this.types,
      required this.sprite});
}
