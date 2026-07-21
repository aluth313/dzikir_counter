import '../entities/dzikir.dart';
import '../repositories/dzikir_repository.dart';

class IncrementCount {
  final DzikirRepository repository;

  IncrementCount(this.repository);

  Future<Dzikir> call() async {
    final dzikir = await repository.getDzikir();
    final newCount = dzikir.count + 1;
    final updatedDzikir = dzikir.copyWith(count: newCount);
    await repository.saveDzikir(updatedDzikir);
    return updatedDzikir;
  }
}
