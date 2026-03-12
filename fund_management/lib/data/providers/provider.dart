import 'package:dio/dio.dart';
import 'package:fund_management/data/data_source/data_source.dart';
import 'package:riverpod/riverpod.dart';

final Provider<Dio> clientProvider = Provider<Dio>((ref) {
  return Dio();
});

final Provider<DataSource> dataSourceProvider = Provider<DataSource>((ref) {
  return DataSource(client: ref.read(clientProvider));
});
