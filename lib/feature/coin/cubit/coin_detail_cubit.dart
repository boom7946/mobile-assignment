import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_assignment/feature/coin/cubit/coin_detial_state.dart';

import '../services/coin_services.dart';

class CoinDetailCubit extends Cubit<CoinDetailState> {
  final CoinService _coinService;

  CoinDetailCubit(this._coinService) : super(const CoinDetailState());

  Future<void> loadCoinDetail(String uuid) async {
    emit(state.copyWith(status: CoinDetailStatus.loading, clearError: true));

    try {
      final result = await _coinService.getCoinDetail(uuid);

      emit(
        state.copyWith(
          status: CoinDetailStatus.success,
          data: result,
          clearError: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CoinDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
