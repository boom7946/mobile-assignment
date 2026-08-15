import 'package:mobile_assignment/core/enums/api_endpoints.dart';
import 'package:mobile_assignment/core/services/api_services.dart';
import 'package:mobile_assignment/feature/coin/model/coin_detail_model.dart';
import 'package:mobile_assignment/feature/coin/model/coin_list_model.dart';

class CoinService {
  final ApiService _apiService;

  CoinService(this._apiService);

  Future<CoinListModel> getCoinsList({
    required int page,
    int limit = 10,
    String? search,
  }) async {
    final response = await _apiService.get(
      ApiEndpoint.COINS,
      queryParameters: {
        'limit': limit,
        'offset': (page - 1) * limit,
        if (search != null && search.isNotEmpty) 'search': search,
      },
    );

    final data = Map<String, dynamic>.from(response.data['data'] ?? {});

    return CoinListModel.fromJson(data);
  }

  Future<CoinDetailModel> getCoinDetail(String uuid) async {
    final response = await _apiService.get('${ApiEndpoint.COIN_DETAIL}/$uuid');

    final data = Map<String, dynamic>.from(response.data['data'] ?? {});

    return CoinDetailModel.fromJson(
      Map<String, dynamic>.from(data['coin'] ?? {}),
    );
  }
}
