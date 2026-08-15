import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  ApiConstants._();

  static String get baseUrl => dotenv.env['COIN_RANKING_BASE_URL'] ?? '';

  static const String apiVersion = '/v2';
}
