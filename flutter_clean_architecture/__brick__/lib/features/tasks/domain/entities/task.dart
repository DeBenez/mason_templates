import 'package:equatable/equatable.dart';

class Task extends Equatable {
  const Task({required this.id, required this.title, required this.isComplete});

  final int id;
  final String title;
  final bool isComplete;

  @override
  List<Object> get props => [id, title, isComplete];
}
