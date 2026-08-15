import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_assignment/feature/coin/model/coin_list_model.dart';
import 'package:mobile_assignment/feature/coin/services/coin_services.dart';

import 'coin_list_state.dart';

class CoinListCubit extends Cubit<CoinListState> {
  final CoinService _coinService;

  CoinListCubit(this._coinService) : super(const CoinListState());

  int _currentPage = 1;

  Timer? _searchDebounce;

  Future<void> loadCoins() async {
    _currentPage = 1;

    emit(
      state.copyWith(
        status: CoinListStatus.loading,
        isLoadingMore: false,
        hasMore: true,
        clearError: true,
      ),
    );

    try {
      final result = await _coinService.getCoinsList(
        page: _currentPage,
        search: state.searchQuery.isEmpty ? null : state.searchQuery,
      );

      emit(
        state.copyWith(
          status: CoinListStatus.success,
          data: result,
          hasMore: result.coins?.isNotEmpty,
          clearError: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CoinListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore) return;

    if (!state.hasMore) return;

    _currentPage++;

    emit(state.copyWith(isLoadingMore: true, clearError: true));

    try {
      final result = await _coinService.getCoinsList(
        page: _currentPage,
        search: state.searchQuery.isEmpty ? null : state.searchQuery,
      );

      final currentCoins = state.data?.coins ?? [];

      final updatedCoins = [...currentCoins, ...result.coins ?? <Coin>[]];

      final updatedData = CoinListModel(
        stats: result.stats,
        coins: updatedCoins,
      );

      emit(
        state.copyWith(
          status: CoinListStatus.success,
          data: updatedData,
          isLoadingMore: false,
          hasMore: result.coins?.isNotEmpty,
        ),
      );
    } catch (e) {
      _currentPage--;

      emit(state.copyWith(isLoadingMore: false, errorMessage: e.toString()));
    }
  }

  Future<void> _performSearch(String query) async {
    final trimmedQuery = query.trim();

    emit(
      state.copyWith(
        searchQuery: trimmedQuery,
        isSearching: trimmedQuery.isNotEmpty,
        status: CoinListStatus.loading,
        hasMore: true,
        clearError: true,
      ),
    );

    _currentPage = 1;

    try {
      final result = await _coinService.getCoinsList(
        page: 1,
        search: trimmedQuery.isEmpty ? null : trimmedQuery,
      );

      emit(
        state.copyWith(
          status: CoinListStatus.success,
          data: result,
          isSearching: trimmedQuery.isNotEmpty,
          hasMore: result.coins?.isNotEmpty,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CoinListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void search(String query) {
    _searchDebounce?.cancel();

    _searchDebounce = Timer(const Duration(seconds: 1), () {
      _performSearch(query);
    });
  }

  Future<void> clearSearch() async {
    _searchDebounce?.cancel();

    emit(state.copyWith(searchQuery: '', isSearching: false, clearError: true));

    await loadCoins();
  }

  Future<void> refresh() async {
    if (state.isSearching) return;

    await loadCoins();
  }
}
