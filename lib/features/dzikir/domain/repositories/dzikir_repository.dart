import '../entities/dzikir.dart';

abstract class DzikirRepository {
  Future<Dzikir> getDzikir();
  Future<void> saveDzikir(Dzikir dzikir);
  Future<void> resetDzikir();
}
