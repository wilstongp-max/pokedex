// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:pokedex_app/features/domain/entities/sprites/pokemon_sprites_entity.dart';
import 'package:pokedex_app/features/domain/entities/types/pokemon_type_entity.dart';

class PokemonServiceEntity {
  final int id;
  final String name;
  final PokemonTypeEntity types;
  final PokemonSpritesEntity sprite;
  PokemonServiceEntity({
    required this.id,
    required this.name,
    required this.types,
    required this.sprite,
  });
}
