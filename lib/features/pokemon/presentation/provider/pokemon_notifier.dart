import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex_app/features/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_app/features/pokemon/presentation/provider/pokemon_state.dart';

class PokemonNotifier extends StateNotifier<PokemonState> {
  final PokemonRepository pokemonRepository;
  static const int _limit = 10;

  PokemonNotifier(this.pokemonRepository) : super(PokemonState.initial());

  Future<void> getPokemonList({bool isInitial = true}) async {
    try {
      if (isInitial) {
        state = state.copyWith(
            isLoading: true,
            currentOffset: 0,
            errorMessage: '',
            hasError: false);
      } else {
        state = state.copyWith(
            isLoadingMore: true, hasError: false, errorMessage: '');
      }
      final pokemonList = await pokemonRepository.getPokemonList(
        offset: isInitial ? 0 : state.currentOffset,
        limit: _limit,
      );
      if (pokemonList.isEmpty) {
        state = state.copyWith(
          hasMoreData: false,
          isLoading: false,
          isLoadingMore: false,
        );
        return;
      }
      final undateList =
          isInitial ? pokemonList : [...state.pokemons, ...pokemonList];

      state = state.copyWith(
        pokemons: undateList,
        isLoading: false,
        isLoadingMore: false,
        currentOffset: isInitial ? _limit : state.currentOffset + _limit,
        hasMoreData: pokemonList.length == _limit,
      );
    } catch (e) {
      debugPrint('Error: $e');
    }
  }
}
