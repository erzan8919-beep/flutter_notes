import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

import 'note.dart';
import 'app_router.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Note> notes = [
    Note(
      title: 'Покупки',
      text: 'Купить хлеб, молоко и яблоки.',
      date: DateTime(2026, 12, 25),
    ),
    Note(
      title: 'Учёба',
      text: 'Повторить Flutter и Dart.',
      date: DateTime(2026, 12, 26),
    ),
    Note(
      title: 'Работа',
      text: 'Закончить проект приложения.',
      date: DateTime(2026, 12, 27),
    ),
    Note(
      title: 'Идеи',
      text: 'Создать собственное мобильное приложение.',
      date: DateTime(2026, 12, 28),
    ),
    Note(
      title: 'Планы',
      text: 'Погулять и отдохнуть.',
      date: DateTime(2026, 12, 29),
    ),
    Note(
      title: 'Задачи',
      text: 'Выполнить домашнее задание.',
      date: DateTime(2026, 12, 30),
    ),
  ];

  void deleteNote(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Удалить заметку?'),
          content: const Text('Вы действительно хотите удалить эту заметку?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Отмена'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  notes.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Удалить', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FA),

      appBar: AppBar(
        title: const Text(
          'Мои заметки',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: notes.isEmpty
          ? const Center(
              child: Text(
                'Заметок пока нет',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];

                return Card(
                  color: Colors.white,
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),

                    title: Text(
                      note.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${note.date.day}.${note.date.month}.${note.date.year}',
                      ),
                    ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => deleteNote(index),
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          tooltip: 'Удалить заметку',
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Colors.grey,
                        ),
                      ],
                    ),

                    onTap: () {
                      context.router.push(NoteDetailRoute(note: note));
                    },
                  ),
                );
              },
            ),
    );
  }
}
