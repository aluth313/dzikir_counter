import '../entities/dzikir.dart';
import '../repositories/dzikir_repository.dart';

class ResetCount {
  final DzikirRepository repository;

  ResetCount(this.repository);

  Future<Dzikir> call() async {
    await repository.resetDzikir();
    return repository.getDzikir();
  }
}
