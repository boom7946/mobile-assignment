import 'package:flutter/material.dart';
import 'package:mobile_assignment/core/utils/market_cap_formatter.dart';
import 'package:mobile_assignment/feature/coin/model/coin_detail_model.dart';
import 'package:mobile_assignment/feature/coin/page/components/coin_icon.dart';
import 'package:url_launcher/url_launcher.dart';

class CoinDetailContent extends StatelessWidget {
  final CoinDetailModel coin;

  const CoinDetailContent({super.key, required this.coin});
  Future<void> _openWebsite(String url) async {
    final uri = Uri.tryParse(url);

    if (uri == null) {
      return;
    }

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final change = double.tryParse(coin.change ?? '0') ?? 0;
    final isPositive = change >= 0;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Center(child: CoinIcon(url: coin.iconUrl, size: 60)),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            coin.name ?? '-',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: coin.color != null
                                  ? Color(
                                      int.parse(
                                        coin.color!.replaceFirst('#', '0xFF'),
                                      ),
                                    )
                                  : Colors.black,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            '(${coin.symbol ?? '-'})',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Price:',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            '\$${double.tryParse(coin.price ?? '0')?.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'Market Cap:',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            '\$${MarketCapFormatter.format(coin.marketCap ?? '0')}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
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

            const SizedBox(height: 24),

            Text(
              coin.description?.trim().isNotEmpty == true
                  ? coin.description!
                  : 'No description',
            ),

            if (coin.websiteUrl?.trim().isNotEmpty == true) ...[
              InkWell(
                onTap: () {
                  _openWebsite(coin.websiteUrl!);
                },
                child: const Text(
                  'Read more',
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.blueAccent,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
