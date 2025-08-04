// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:pokedex_app/features/domain/entities/sprites/pokemon_other_sprites_entity.dart';

class PokemonSpritesEntity {
  final String frontDefault;
  final PokemonOtherSpritesEntity? other;
  PokemonSpritesEntity({
    required this.frontDefault,
    this.other,
  });
}
