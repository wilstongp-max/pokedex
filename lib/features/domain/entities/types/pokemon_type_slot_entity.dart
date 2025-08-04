// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:pokedex_app/features/domain/entities/types/pokemon_type_entity.dart';

class PokemonTypeSlotEntity {
  final int slot;
  final PokemonTypeEntity type;
  PokemonTypeSlotEntity({
    required this.slot,
    required this.type,
  });
}
