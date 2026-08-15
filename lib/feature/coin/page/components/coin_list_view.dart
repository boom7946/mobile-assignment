import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_assignment/feature/coin/cubit/coin_list_cubit.dart';
import 'package:mobile_assignment/feature/coin/cubit/coin_list_state.dart';
import 'package:mobile_assignment/feature/coin/page/components/coin_content.dart';
import 'package:mobile_assignment/feature/coin/page/components/coin_search_bar.dart';
import 'package:mobile_assignment/feature/coin/page/components/empty_view.dart';
import 'package:mobile_assignment/feature/coin/page/components/error_view.dart';

class CoinListView extends StatelessWidget {
  final TextEditingController searchController;
  final ScrollController scrollController;
  const CoinListView({
    super.key,
    required this.searchController,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoinListCubit, CoinListState>(
      builder: (context, state) {
        if (state.data == null) {
          if (state.status == CoinListStatus.loading) {
            return const Center(child: CupertinoActivityIndicator());
          }

          if (state.status == CoinListStatus.failure) {
            return ErrorView(
              message: state.errorMessage,
              onRetry: () {
                context.read<CoinListCubit>().loadCoins();
              },
            );
          }

          return const SizedBox.shrink();
        }

        final coins = state.data?.coins ?? [];

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: CoinSearchBar(
                controller: searchController,
                onChanged: context.read<CoinListCubit>().search,
                onClear: () {
                  searchController.clear();
                  context.read<CoinListCubit>().clearSearch();
                },
              ),
            ),

            Flexible(
              child: Builder(
                builder: (_) {
                  if (coins.isEmpty) {
                    return const EmptyView();
                  }

                  return CoinContent(
                    state: state,
                    searchController: searchController,
                    scrollController: scrollController,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
