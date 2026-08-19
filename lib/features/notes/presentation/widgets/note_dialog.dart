import 'package:flutter/material.dart';
import 'package:el_hamaky_store/features/notes/domain/entities/note_entity.dart';

class NoteDialog extends StatefulWidget {
  final NoteEntity? note;

  const NoteDialog({super.key, this.note});

  static Future<String?> show(BuildContext context, {NoteEntity? note}) {
    return showDialog<String>(
      context: context,
      builder: (context) => NoteDialog(note: note),
    );
  }

  @override
  State<NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<NoteDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.note?.body ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.note == null ? 'Add note' : 'Edit note'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 4,
        textInputAction: TextInputAction.done,
        decoration: const InputDecoration(
          hintText: 'Write something meaningful',
          border: OutlineInputBorder(),
        ),
        onSubmitted: (_) => Navigator.of(context).pop(_controller.text),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
