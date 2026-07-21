import '../entities/dzikir.dart';
import '../repositories/dzikir_repository.dart';

class GetDzikir {
  final DzikirRepository repository;

  GetDzikir(this.repository);

  Future<Dzikir> call() async {
    return await repository.getDzikir();
  }
}
