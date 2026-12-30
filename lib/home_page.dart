import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

import 'note.dart';
import 'app_router.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  HomePage({super.key});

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мои заметки'), centerTitle: true),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notes.length,

        itemBuilder: (context, index) {
          final note = notes[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),

            child: ListTile(
              title: Text(
                note.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text(
                '${note.date.day}.${note.date.month}.${note.date.year}',
              ),

              trailing: const Icon(Icons.arrow_forward_ios, size: 18),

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
