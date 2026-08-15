import 'package:equatable/equatable.dart';

import '../model/coin_detail_model.dart';

enum CoinDetailStatus { initial, loading, success, failure }

class CoinDetailState extends Equatable {
  final CoinDetailStatus status;
  final CoinDetailModel? data;
  final String? errorMessage;

  const CoinDetailState({
    this.status = CoinDetailStatus.initial,
    this.data,
    this.errorMessage,
  });

  CoinDetailState copyWith({
    CoinDetailStatus? status,
    CoinDetailModel? data,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CoinDetailState(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, data, errorMessage];
}
