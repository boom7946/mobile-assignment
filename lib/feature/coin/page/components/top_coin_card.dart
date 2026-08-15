import 'package:flutter/material.dart';
import 'package:mobile_assignment/core/utils/market_cap_formatter.dart';
import 'package:mobile_assignment/feature/coin/model/coin_list_model.dart';
import 'package:mobile_assignment/feature/coin/page/components/coin_icon.dart';

class TopCoinCard extends StatelessWidget {
  final Coin coin;
  final VoidCallback? onTap;

  const TopCoinCard({super.key, required this.coin, this.onTap});

  @override
  Widget build(BuildContext context) {
    final change = double.tryParse(coin.change ?? '0') ?? 0;
    final isPositive = change >= 0;

    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF9F6FC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black.withValues(alpha: 0.06)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CoinIcon(url: coin.iconUrl, size: 48),
            SizedBox(width: 16),
            Text(
              coin.name ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 4),
            Text(
              '\$${(double.tryParse(coin.price ?? '0') ?? 0).toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
            ),
            SizedBox(height: 4),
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
      ),
    );
  }
}
