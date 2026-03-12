import 'package:fund_management/data/providers/provider.dart';
import 'package:fund_management/data/repository/i_repository.dart';
import 'package:fund_management/domain/repository/repository.dart';
import 'package:fund_management/domain/use_case/get_funds.dart';
import 'package:riverpod/riverpod.dart';

final Provider<IRepository> repositoryProvider = Provider<IRepository>((ref) {
  return Repository(dataSource: ref.read(dataSourceProvider));
});

final Provider<GetFundsUseCase> getFundsUseCaseProvider =
    Provider<GetFundsUseCase>((ref) {
      return GetFundsUseCase(repository: ref.read(repositoryProvider));
    });
