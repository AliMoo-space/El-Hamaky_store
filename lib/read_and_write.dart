import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ReadAndWrite extends StatefulWidget {
  const ReadAndWrite({super.key});

  @override
  State<ReadAndWrite> createState() => _ReadAndWriteState();
}

final textController = TextEditingController();

class _ReadAndWriteState extends State<ReadAndWrite> {
  void addNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: TextField(controller: textController),

        actions: [
          TextButton(
            onPressed: () {
              saveNote();
              Navigator.pop(context);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  void saveNote() async {
    if (textController.text.trim().isEmpty) return;
    try {
      await Supabase.instance.client.from('notes').insert({
        'body': textController.text,
      });
      textController.clear();
    } on Exception catch (e) {
      log(e.toString());
    }
  }

  final _noteStream = Supabase.instance.client
      .from('notes')
      .stream(primaryKey: ['id']);

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Read and Write')),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: _noteStream,
        builder: (context, snapshot) {
          //is loading
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          //is loaded
          final notes = snapshot.data!;
          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];

              final noteText = note['body'];

              return Center(child: Text(noteText));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          addNote();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
