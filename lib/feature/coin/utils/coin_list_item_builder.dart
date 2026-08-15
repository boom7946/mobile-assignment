import 'package:mobile_assignment/feature/coin/model/coin_list_item_model.dart';

import '../model/coin_list_model.dart';

class CoinListItemBuilder {
  CoinListItemBuilder._();

  static const List<int> _invitePositions = [5, 10, 20, 40, 80, 160];

  static List<CoinListItem> build(List<Coin> coins) {
    final items = <CoinListItem>[];

    for (var index = 0; index < coins.length; index++) {
      final position = index + 1;

      if (_invitePositions.contains(position)) {
        items.add(const InviteFriendsListItem());
      }

      items.add(CoinListCoinItem(coins[index]));
    }

    return items;
  }
}
