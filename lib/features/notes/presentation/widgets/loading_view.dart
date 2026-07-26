import 'package:flutter/material.dart';

class NotesLoadingView extends StatelessWidget {
  final String message;

  const NotesLoadingView({super.key, this.message = 'Loading notes...'});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(message),
        ],
      ),
    );
  }
}
