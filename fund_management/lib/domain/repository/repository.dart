import 'package:fund_management/data/data_source/data_source.dart';
import 'package:fund_management/data/entities/funds/fund.dart';
import 'package:fund_management/data/repository/i_repository.dart';
import 'package:fund_management/data/results/result.dart';

class Repository implements IRepository {
  final DataSource _dataSource;

  Repository({required DataSource dataSource}) : _dataSource = dataSource;

  @override
  FutureResultList<Fund> getFunds() {
    return _dataSource.getFunds();
  }
}
