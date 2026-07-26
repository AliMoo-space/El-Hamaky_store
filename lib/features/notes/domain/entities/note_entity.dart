import 'package:equatable/equatable.dart';

class NoteEntity extends Equatable {
  final int id;
  final String body;
  final DateTime createdAt;

  const NoteEntity({
    required this.id,
    required this.body,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, body, createdAt];

  NoteEntity copyWith({int? id, String? body, DateTime? createdAt}) {
    return NoteEntity(
      id: id ?? this.id,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
