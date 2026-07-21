class Dzikir {
  final int count;
  final int target;
  final String name;

  const Dzikir({
    required this.count,
    required this.target,
    required this.name,
  });

  Dzikir copyWith({
    int? count,
    int? target,
    String? name,
  }) {
    return Dzikir(
      count: count ?? this.count,
      target: target ?? this.target,
      name: name ?? this.name,
    );
  }
}
