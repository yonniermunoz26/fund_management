import 'package:dio/dio.dart';
import 'package:fund_management/data/models/funds/fund.dart';
import 'package:fund_management/data/results/result.dart';

class DataSource {
  final Dio _client;
  final String _baseUrl = 'http://localhost:3000';

  DataSource({required Dio client}) : _client = client;

  FutureResultList<FundModel> getFunds() async {
    try {
      await Future.delayed(
        const Duration(seconds: 2),
      ); // Simulate network delay
      final response = await _client.get('$_baseUrl/funds');
      final data = response.data as List<dynamic>;
      final funds = data
          .map((json) => FundModel.fromJson(json as Map<String, dynamic>))
          .toList();
      return Success(funds);
    } catch (e) {
      return Error(BackError(message: e.toString(), code: 500));
    }
  }
}
