class CoinDetailModel {
  final String? uuid;
  final String? symbol;
  final String? name;
  final String? description;
  final String? color;
  final String? iconUrl;
  final String? websiteUrl;
  final String? marketCap;
  final String? price;
  final String? change;

  const CoinDetailModel({
    this.uuid,
    this.symbol,
    this.name,
    this.description,
    this.color,
    this.iconUrl,
    this.websiteUrl,
    this.marketCap,
    this.price,
    this.change,
  });

  factory CoinDetailModel.fromJson(Map<String, dynamic> json) {
    return CoinDetailModel(
      uuid: json['uuid'] as String?,
      symbol: json['symbol'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      color: json['color'] as String?,
      iconUrl: json['iconUrl'] as String?,
      websiteUrl: json['websiteUrl'] as String?,
      marketCap: json['marketCap'] as String?,
      price: json['price'] as String?,
      change: json["change"] as String?,
    );
  }
}
