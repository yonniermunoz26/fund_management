import 'package:fund_management/data/entities/funds/fund.dart';
import 'package:fund_management/data/repository/i_repository.dart';
import 'package:fund_management/data/results/result.dart';

class GetFundsUseCase {
  final IRepository _repository;

  const GetFundsUseCase({required IRepository repository})
    : _repository = repository;

  FutureResultList<Fund> call() {
    return _repository.getFunds();
  }
}
