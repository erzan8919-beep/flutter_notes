import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

import 'note.dart';

@RoutePage()
class NoteDetailPage extends StatefulWidget {
  final Note note;

  const NoteDetailPage({super.key, required this.note});

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  final ValueNotifier<bool> isPinned = ValueNotifier<bool>(false);

  @override
  void dispose() {
    isPinned.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Заметка'), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              widget.note.title,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              '${widget.note.date.day}.'
              '${widget.note.date.month}.'
              '${widget.note.date.year}',

              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 25),

            Text(widget.note.text, style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 30),

            ValueListenableBuilder<bool>(
              valueListenable: isPinned,

              builder: (context, pinned, child) {
                return ElevatedButton.icon(
                  onPressed: () {
                    isPinned.value = !isPinned.value;
                  },

                  icon: Icon(pinned ? Icons.push_pin : Icons.push_pin_outlined),

                  label: Text(pinned ? 'Закреплено' : 'Закрепить'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
