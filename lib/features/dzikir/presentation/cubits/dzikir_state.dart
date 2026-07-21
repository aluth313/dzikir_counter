import 'package:equatable/equatable.dart';
import '../../domain/entities/dzikir.dart';

class DzikirState extends Equatable {
  final Dzikir dzikir;
  final bool isLoading;

  const DzikirState({
    this.dzikir = const Dzikir(count: 0, target: 33, name: 'Subhanallah'),
    this.isLoading = false,
  });

  double get progress => dzikir.count / dzikir.target;

  DzikirState copyWith({
    Dzikir? dzikir,
    bool? isLoading,
  }) {
    return DzikirState(
      dzikir: dzikir ?? this.dzikir,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [dzikir, isLoading];
}
