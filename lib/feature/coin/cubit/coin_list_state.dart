import 'package:equatable/equatable.dart';
import 'package:mobile_assignment/feature/coin/model/coin_list_model.dart';

enum CoinListStatus { initial, loading, success, failure }

class CoinListState extends Equatable {
  final CoinListStatus status;
  final CoinListModel? data;

  final bool isLoadingMore;
  final bool hasMore;

  final String searchQuery;
  final bool isSearching;

  final String? errorMessage;

  const CoinListState({
    this.status = CoinListStatus.initial,
    this.data,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.searchQuery = '',
    this.isSearching = false,
    this.errorMessage,
  });

  CoinListState copyWith({
    CoinListStatus? status,
    CoinListModel? data,
    bool? isLoadingMore,
    bool? hasMore,
    String? searchQuery,
    bool? isSearching,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CoinListState(
      status: status ?? this.status,
      data: data ?? this.data,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      searchQuery: searchQuery ?? this.searchQuery,
      isSearching: isSearching ?? this.isSearching,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    data,
    isLoadingMore,
    hasMore,
    searchQuery,
    isSearching,
    errorMessage,
  ];
}
