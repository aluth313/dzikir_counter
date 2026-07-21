import '../../domain/entities/dzikir.dart';
import '../../domain/repositories/dzikir_repository.dart';
import '../datasources/dzikir_local_datasource.dart';
import '../models/dzikir_model.dart';

class DzikirRepositoryImpl implements DzikirRepository {
  final DzikirLocalDataSource localDataSource;

  DzikirRepositoryImpl({required this.localDataSource});

  @override
  Future<Dzikir> getDzikir() async {
    return await localDataSource.getDzikir();
  }

  @override
  Future<void> saveDzikir(Dzikir dzikir) async {
    final model = DzikirModel.fromEntity(dzikir);
    await localDataSource.saveDzikir(model);
  }

  @override
  Future<void> resetDzikir() async {
    await localDataSource.resetDzikir();
  }
}
