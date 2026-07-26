import 'package:flutter/material.dart';

class NotesEmptyView extends StatelessWidget {
  final Future<void> Function() onRefresh;

  const NotesEmptyView({super.key, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(height: 120),
          Icon(Icons.sticky_note_2_outlined, size: 72),
          SizedBox(height: 16),
          Center(
            child: Text(
              'No notes yet. Add your first one.',
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
