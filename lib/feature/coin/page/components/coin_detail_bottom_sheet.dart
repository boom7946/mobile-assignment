import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_assignment/core/networks/api_clients.dart';
import 'package:mobile_assignment/core/services/api_services.dart';
import 'package:mobile_assignment/feature/coin/cubit/coin_detail_cubit.dart';
import 'package:mobile_assignment/feature/coin/cubit/coin_detial_state.dart';
import 'package:mobile_assignment/feature/coin/page/components/coin_detail_content.dart';
import 'package:mobile_assignment/feature/coin/services/coin_services.dart';

import 'error_view.dart';

class CoinDetailBottomSheet extends StatefulWidget {
  final String uuid;

  const CoinDetailBottomSheet({super.key, required this.uuid});

  @override
  State<CoinDetailBottomSheet> createState() => _CoinDetailBottomSheetState();
}

class _CoinDetailBottomSheetState extends State<CoinDetailBottomSheet> {
  late final CoinDetailCubit _cubit;

  @override
  void initState() {
    super.initState();

    _cubit = CoinDetailCubit(CoinService(ApiService(ApiClient())))
      ..loadCoinDetail(widget.uuid);
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: SafeArea(
        child: BlocBuilder<CoinDetailCubit, CoinDetailState>(
          builder: (context, state) {
            if (state.status == CoinDetailStatus.loading &&
                state.data == null) {
              return const SizedBox(
                height: 200,
                child: Center(child: CupertinoActivityIndicator()),
              );
            }

            if (state.status == CoinDetailStatus.failure &&
                state.data == null) {
              return SizedBox(
                height: 200,
                child: ErrorView(
                  message: state.errorMessage,
                  onRetry: () {
                    context.read<CoinDetailCubit>().loadCoinDetail(widget.uuid);
                  },
                ),
              );
            }

            if (state.data == null) {
              return const SizedBox.shrink();
            }

            return CoinDetailContent(coin: state.data!);
          },
        ),
      ),
    );
  }
}
