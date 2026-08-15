import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_assignment/feature/coin/cubit/coin_list_cubit.dart';
import 'package:mobile_assignment/feature/coin/cubit/coin_list_state.dart';
import 'package:mobile_assignment/feature/coin/model/coin_list_item_model.dart';
import 'package:mobile_assignment/feature/coin/model/coin_list_model.dart';
import 'package:mobile_assignment/feature/coin/page/components/coin_card.dart';
import 'package:mobile_assignment/feature/coin/page/components/coin_detail_bottom_sheet.dart';
import 'package:mobile_assignment/feature/coin/page/components/invite_friends_item.dart';
import 'package:mobile_assignment/feature/coin/page/components/top_coins_section.dart';
import 'package:mobile_assignment/feature/coin/utils/coin_list_item_builder.dart';

class CoinContent extends StatelessWidget {
  final CoinListState state;
  final TextEditingController searchController;
  final ScrollController scrollController;

  const CoinContent({
    super.key,
    required this.state,
    required this.searchController,
    required this.scrollController,
  });

  void onPreeedShowCoinDetail(BuildContext context, Coin? coin) {
    if (coin != null) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) {
          return CoinDetailBottomSheet(uuid: coin.uuid!);
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final coins = state.data!.coins;

    final mainCoins = state.isSearching
        ? coins
        : coins?.where((coin) => (coin.rank ?? 1) > 3).toList();

    final items = CoinListItemBuilder.build(mainCoins ?? <Coin>[]);
    final physics = state.isSearching
        ? const ClampingScrollPhysics()
        : const AlwaysScrollableScrollPhysics();
    return RefreshIndicator(
      
      onRefresh: state.isSearching
          ? () async {}
          : () => context.read<CoinListCubit>().refresh(),
      child: CustomScrollView(
        controller: scrollController,
        physics: physics,
        slivers: [
          if (!state.isSearching)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TopCoinsSection(
                  coins: coins ?? [],
                  onTap: (coins) => onPreeedShowCoinDetail(context, coins),
                ),
              ),
            ),

          if (coins?.isNotEmpty == true) ...{
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = items[index];

                if (item is CoinListCoinItem) {
                  return CoinCard(
                    coin: item.coin,
                    onTap: () => onPreeedShowCoinDetail(context, item.coin),
                  );
                }

                if (item is InviteFriendsListItem) {
                  return const InviteFriendsItem();
                }

                return const SizedBox.shrink();
              }, childCount: items.length),
            ),
          },
          if (state.isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CupertinoActivityIndicator()),
              ),
            ),
        ],
      ),
    );
  }
}
