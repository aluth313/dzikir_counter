import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_dzikir.dart';
import '../../domain/usecases/increment_count.dart';
import '../../domain/usecases/reset_count.dart';
import 'dzikir_state.dart';

class DzikirCubit extends Cubit<DzikirState> {
  final GetDzikir getDzikir;
  final IncrementCount incrementCount;
  final ResetCount resetCount;

  DzikirCubit({
    required this.getDzikir,
    required this.incrementCount,
    required this.resetCount,
  }) : super(const DzikirState());

  Future<void> loadDzikir() async {
    emit(state.copyWith(isLoading: true));
    final dzikir = await getDzikir();
    emit(state.copyWith(dzikir: dzikir, isLoading: false));
  }

  Future<void> increment() async {
    final dzikir = await incrementCount();
    emit(state.copyWith(dzikir: dzikir));
  }

  Future<void> reset() async {
    final dzikir = await resetCount();
    emit(state.copyWith(dzikir: dzikir));
  }
}
