enum PrioritasTugas { rendah, sedang, tinggi }

extension PrioritasTugasExt on PrioritasTugas {
  String get label => switch (this) {
        PrioritasTugas.rendah => 'Rendah',
        PrioritasTugas.sedang => 'Sedang',
        PrioritasTugas.tinggi => 'Tinggi',
      };
}

class Task {
  const Task({
    required this.id,
    required this.title,
    this.description,
    this.tenggat,
    this.priority = PrioritasTugas.rendah,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String? description;
  final DateTime? tenggat;
  final PrioritasTugas priority;
  final bool isDone;

  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? tenggat,
    PrioritasTugas? priority,
    bool? isDone,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      tenggat: tenggat ?? this.tenggat,
      priority: priority ?? this.priority,
      isDone: isDone ?? this.isDone,
    );
  }
}