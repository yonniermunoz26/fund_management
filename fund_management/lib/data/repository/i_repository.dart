import 'package:fund_management/data/entities/funds/fund.dart';
import 'package:fund_management/data/results/result.dart';

abstract class IRepository {
  FutureResultList<Fund> getFunds();
}
