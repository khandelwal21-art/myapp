class Task {
  final int id;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final bool isDone;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    this.isDone = false, required bool isTodayTask,
  });

  Task copyWith({bool? isDone}) {
    return Task(
      id: id,
      title: title,
      description: description,
      startTime: startTime,
      endTime: endTime,
      isDone: isDone ?? this.isDone, 
      isTodayTask: false,
    );
  }
}
