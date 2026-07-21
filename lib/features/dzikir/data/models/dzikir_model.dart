import '../../domain/entities/dzikir.dart';

class DzikirModel extends Dzikir {
  const DzikirModel({
    required super.count,
    required super.target,
    required super.name,
  });

  factory DzikirModel.fromJson(Map<String, dynamic> json) {
    return DzikirModel(
      count: json['count'] ?? 0,
      target: json['target'] ?? 33,
      name: json['name'] ?? 'Subhanallah',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'target': target,
      'name': name,
    };
  }

  factory DzikirModel.fromEntity(Dzikir dzikir) {
    return DzikirModel(
      count: dzikir.count,
      target: dzikir.target,
      name: dzikir.name,
    );
  }
}
