import 'coin_list_model.dart';

sealed class CoinListItem {
  const CoinListItem();
}

class CoinListCoinItem extends CoinListItem {
  final Coin coin;

  const CoinListCoinItem(this.coin);
}

class InviteFriendsListItem extends CoinListItem {
  const InviteFriendsListItem();
}