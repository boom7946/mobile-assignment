// ignore_for_file: constant_identifier_names

import '../constants/api_constants.dart';

class ApiEndpoint {
  ApiEndpoint._();

  static const String COINS = '${ApiConstants.apiVersion}/coins';

  static const String COIN_DETAIL = '${ApiConstants.apiVersion}/coin';
}
