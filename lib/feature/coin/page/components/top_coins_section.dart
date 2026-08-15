import 'package:flutter/material.dart';
import 'package:mobile_assignment/feature/coin/model/coin_list_model.dart';
import 'package:mobile_assignment/feature/coin/page/components/top_coin_card.dart';

import 'coin_card.dart';

class TopCoinsSection extends StatelessWidget {
  final List<Coin> coins;
  final void Function(Coin coin) onTap;

  const TopCoinsSection({super.key, required this.coins, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final topCoins = coins
        .where((coin) => (coin.rank ?? 1) <= 3)
        .take(3)
        .toList();

    if (topCoins.isEmpty) {
      return const SizedBox.shrink();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: topCoins.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        final coin = topCoins[index];
    
        return TopCoinCard(coin: coin, onTap: () => onTap(coin));
      },
    );
  }
}
