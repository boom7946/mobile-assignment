import 'package:flutter/material.dart';
import 'package:mobile_assignment/core/components/card_list.dart';
import 'package:mobile_assignment/core/utils/market_cap_formatter.dart';
import 'package:mobile_assignment/feature/coin/model/coin_list_model.dart';
import 'package:mobile_assignment/feature/coin/page/components/coin_icon.dart';

class CoinCard extends StatelessWidget {
  final Coin coin;
  final VoidCallback? onTap;

  const CoinCard({super.key, required this.coin, this.onTap});

  @override
  Widget build(BuildContext context) {
    final change = double.tryParse(coin.change ?? '0') ?? 0;
    final isPositive = change >= 0;

    return CardList(
      icon: CoinIcon(url: coin.iconUrl, size: 48),
      title: Text(
        coin.name ?? '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 16),
      ),
      description: Text(
        '\$${MarketCapFormatter.format(coin.marketCap ?? '0')}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
      leading: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '\$${(double.tryParse(coin.price ?? '0') ?? 0).toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          SizedBox(width: 12),
          Container(
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: isPositive ? Colors.green : Colors.red,
            ),
            child: Text(
              '${isPositive ? '+' : '-'} ${change.toStringAsFixed(2)}%',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
      onTap: onTap,
    );
  }
}
