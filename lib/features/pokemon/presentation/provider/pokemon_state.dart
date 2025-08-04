// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:pokedex_app/features/domain/entities/pokemon_service_entity.dart';

class PokemonState {
  final List<PokemonServiceEntity> pokemons;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMoreData;
  final bool hasError;
  final int currentOffset;
  final String? errorMessage;

  PokemonState({
    this.pokemons = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMoreData = false,
    this.hasError = false,
    this.currentOffset = 0,
    this.errorMessage = '',
  });

  factory PokemonState.initial() {
    return PokemonState(
      pokemons: [],
      isLoading: false,
      isLoadingMore: false,
      currentOffset: 0,
      hasError: false,
      errorMessage: '',
      hasMoreData: false,
    );
  }
  PokemonState copyWith({
    List<PokemonServiceEntity>? pokemons,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMoreData,
    int? currentOffset,
    bool? hasError = false,
    String? errorMessage,
  }) {
    return PokemonState(
      pokemons: pokemons ?? this.pokemons,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentOffset: currentOffset ?? this.currentOffset,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
      hasMoreData: hasMoreData ?? this.hasMoreData,
    );
  }
}
