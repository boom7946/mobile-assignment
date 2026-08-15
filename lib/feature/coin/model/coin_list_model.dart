// To parse this JSON data, do
//
//     final coinListModel = coinListModelFromJson(jsonString);

import 'dart:convert';

CoinListModel coinListModelFromJson(String str) => CoinListModel.fromJson(json.decode(str));

String coinListModelToJson(CoinListModel data) => json.encode(data.toJson());

class CoinListModel {
    final Stats? stats;
    final List<Coin>? coins;

    CoinListModel({
        this.stats,
        this.coins,
    });

    CoinListModel copyWith({
        Stats? stats,
        List<Coin>? coins,
    }) => 
        CoinListModel(
            stats: stats ?? this.stats,
            coins: coins ?? this.coins,
        );

    factory CoinListModel.fromJson(Map<String, dynamic> json) => CoinListModel(
        stats: json["stats"] == null ? null : Stats.fromJson(json["stats"]),
        coins: json["coins"] == null ? [] : List<Coin>.from(json["coins"]!.map((x) => Coin.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "stats": stats?.toJson(),
        "coins": coins == null ? [] : List<dynamic>.from(coins!.map((x) => x.toJson())),
    };
}

class Coin {
    final String? uuid;
    final String? symbol;
    final String? name;
    final String? color;
    final String? iconUrl;
    final String? marketCap;
    final String? price;
    final int? listedAt;
    final int? tier;
    final String? change;
    final int? rank;
    final List<String>? sparkline;
    final AllTimeHigh? allTimeHigh;
    final bool? lowVolume;
    final String? coinrankingUrl;
    final String? the24HVolume;
    final String? btcPrice;
    final List<dynamic>? contractAddresses;
    final bool? isWrappedTrustless;
    final dynamic wrappedTo;
    final String? coinGeckoId;
    final String? coinMarketCapId;

    Coin({
        this.uuid,
        this.symbol,
        this.name,
        this.color,
        this.iconUrl,
        this.marketCap,
        this.price,
        this.listedAt,
        this.tier,
        this.change,
        this.rank,
        this.sparkline,
        this.allTimeHigh,
        this.lowVolume,
        this.coinrankingUrl,
        this.the24HVolume,
        this.btcPrice,
        this.contractAddresses,
        this.isWrappedTrustless,
        this.wrappedTo,
        this.coinGeckoId,
        this.coinMarketCapId,
    });

    Coin copyWith({
        String? uuid,
        String? symbol,
        String? name,
        String? color,
        String? iconUrl,
        String? marketCap,
        String? price,
        int? listedAt,
        int? tier,
        String? change,
        int? rank,
        List<String>? sparkline,
        AllTimeHigh? allTimeHigh,
        bool? lowVolume,
        String? coinrankingUrl,
        String? the24HVolume,
        String? btcPrice,
        List<dynamic>? contractAddresses,
        bool? isWrappedTrustless,
        dynamic wrappedTo,
        String? coinGeckoId,
        String? coinMarketCapId,
    }) => 
        Coin(
            uuid: uuid ?? this.uuid,
            symbol: symbol ?? this.symbol,
            name: name ?? this.name,
            color: color ?? this.color,
            iconUrl: iconUrl ?? this.iconUrl,
            marketCap: marketCap ?? this.marketCap,
            price: price ?? this.price,
            listedAt: listedAt ?? this.listedAt,
            tier: tier ?? this.tier,
            change: change ?? this.change,
            rank: rank ?? this.rank,
            sparkline: sparkline ?? this.sparkline,
            allTimeHigh: allTimeHigh ?? this.allTimeHigh,
            lowVolume: lowVolume ?? this.lowVolume,
            coinrankingUrl: coinrankingUrl ?? this.coinrankingUrl,
            the24HVolume: the24HVolume ?? this.the24HVolume,
            btcPrice: btcPrice ?? this.btcPrice,
            contractAddresses: contractAddresses ?? this.contractAddresses,
            isWrappedTrustless: isWrappedTrustless ?? this.isWrappedTrustless,
            wrappedTo: wrappedTo ?? this.wrappedTo,
            coinGeckoId: coinGeckoId ?? this.coinGeckoId,
            coinMarketCapId: coinMarketCapId ?? this.coinMarketCapId,
        );

    factory Coin.fromJson(Map<String, dynamic> json) => Coin(
        uuid: json["uuid"],
        symbol: json["symbol"],
        name: json["name"],
        color: json["color"],
        iconUrl: json["iconUrl"],
        marketCap: json["marketCap"],
        price: json["price"],
        listedAt: json["listedAt"],
        tier: json["tier"],
        change: json["change"],
        rank: json["rank"],
        sparkline: json["sparkline"] == null ? [] : List<String>.from(json["sparkline"]!.map((x) => x)),
        allTimeHigh: json["allTimeHigh"] == null ? null : AllTimeHigh.fromJson(json["allTimeHigh"]),
        lowVolume: json["lowVolume"],
        coinrankingUrl: json["coinrankingUrl"],
        the24HVolume: json["24hVolume"],
        btcPrice: json["btcPrice"],
        contractAddresses: json["contractAddresses"] == null ? [] : List<dynamic>.from(json["contractAddresses"]!.map((x) => x)),
        isWrappedTrustless: json["isWrappedTrustless"],
        wrappedTo: json["wrappedTo"],
        coinGeckoId: json["coinGeckoId"],
        coinMarketCapId: json["coinMarketCapId"],
    );

    Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "symbol": symbol,
        "name": name,
        "color": color,
        "iconUrl": iconUrl,
        "marketCap": marketCap,
        "price": price,
        "listedAt": listedAt,
        "tier": tier,
        "change": change,
        "rank": rank,
        "sparkline": sparkline == null ? [] : List<dynamic>.from(sparkline!.map((x) => x)),
        "allTimeHigh": allTimeHigh?.toJson(),
        "lowVolume": lowVolume,
        "coinrankingUrl": coinrankingUrl,
        "24hVolume": the24HVolume,
        "btcPrice": btcPrice,
        "contractAddresses": contractAddresses == null ? [] : List<dynamic>.from(contractAddresses!.map((x) => x)),
        "isWrappedTrustless": isWrappedTrustless,
        "wrappedTo": wrappedTo,
        "coinGeckoId": coinGeckoId,
        "coinMarketCapId": coinMarketCapId,
    };
}

class AllTimeHigh {
    final String? price;
    final int? timestamp;

    AllTimeHigh({
        this.price,
        this.timestamp,
    });

    AllTimeHigh copyWith({
        String? price,
        int? timestamp,
    }) => 
        AllTimeHigh(
            price: price ?? this.price,
            timestamp: timestamp ?? this.timestamp,
        );

    factory AllTimeHigh.fromJson(Map<String, dynamic> json) => AllTimeHigh(
        price: json["price"],
        timestamp: json["timestamp"],
    );

    Map<String, dynamic> toJson() => {
        "price": price,
        "timestamp": timestamp,
    };
}

class Stats {
    final int? total;
    final int? totalCoins;
    final int? totalMarkets;
    final int? totalExchanges;
    final String? totalMarketCap;
    final String? total24HVolume;

    Stats({
        this.total,
        this.totalCoins,
        this.totalMarkets,
        this.totalExchanges,
        this.totalMarketCap,
        this.total24HVolume,
    });

    Stats copyWith({
        int? total,
        int? totalCoins,
        int? totalMarkets,
        int? totalExchanges,
        String? totalMarketCap,
        String? total24HVolume,
    }) => 
        Stats(
            total: total ?? this.total,
            totalCoins: totalCoins ?? this.totalCoins,
            totalMarkets: totalMarkets ?? this.totalMarkets,
            totalExchanges: totalExchanges ?? this.totalExchanges,
            totalMarketCap: totalMarketCap ?? this.totalMarketCap,
            total24HVolume: total24HVolume ?? this.total24HVolume,
        );

    factory Stats.fromJson(Map<String, dynamic> json) => Stats(
        total: json["total"],
        totalCoins: json["totalCoins"],
        totalMarkets: json["totalMarkets"],
        totalExchanges: json["totalExchanges"],
        totalMarketCap: json["totalMarketCap"],
        total24HVolume: json["total24hVolume"],
    );

    Map<String, dynamic> toJson() => {
        "total": total,
        "totalCoins": totalCoins,
        "totalMarkets": totalMarkets,
        "totalExchanges": totalExchanges,
        "totalMarketCap": totalMarketCap,
        "total24hVolume": total24HVolume,
    };
}
