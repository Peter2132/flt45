import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Заметки',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const NotesScreen(),
    );
  }
}

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final TextEditingController _noteController = TextEditingController();
  final List<String> _notes = [];
  int? _editingIndex;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _addNote() {
    if (_noteController.text.isNotEmpty) {
      setState(() {
        _notes.add(_noteController.text);
        _noteController.clear();
      });
    }
  }

  void _deleteNote(int index) {
    setState(() {
      _notes.removeAt(index);
      if (_editingIndex == index) {
        _editingIndex = null;
        _noteController.clear();
      } else if (_editingIndex != null && _editingIndex! > index) {
        _editingIndex = _editingIndex! - 1;
      }
    });
  }

  void _startEditing(int index) {
    setState(() {
      _editingIndex = index;
      _noteController.text = _notes[index];
    });
  }

  void _updateNote() {
    if (_editingIndex != null && _noteController.text.isNotEmpty) {
      setState(() {
        _notes[_editingIndex!] = _noteController.text;
        _editingIndex = null;
        _noteController.clear();
      });
    }
  }

  void _cancelEditing() {
    setState(() {
      _editingIndex = null;
      _noteController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои заметки'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Поле ввода
            TextField(
              controller: _noteController,
              decoration: InputDecoration(
                hintText: 'Введите заметку...',
                border: const OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 8),

            // Кнопки сохранения/обновления/отмены
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_editingIndex != null) ...[
                  GestureDetector(
                    onTap: _updateNote,
                    child: const Text(
                      'Обновить',
                      style: TextStyle(color: Colors.green, fontSize: 16),
                    ),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: _cancelEditing,
                    child: const Text(
                      'Отменить',
                      style: TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  ),
                ] else ...[
                  GestureDetector(
                    onTap: _addNote,
                    child: const Text(
                      'Сохранить',
                      style: TextStyle(color: Colors.blue, fontSize: 16),
                    ),
                  ),
                ],
              ],
            ),

            const SizedBox(height: 20),

            // Заголовок списка
            Row(
              children: [
                Text(
                  'Список заметок:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Список заметок
            Expanded(
              child: _notes.isEmpty
                  ? const Center(child: Text('Нет заметок'))
                  : ListView.builder(
                      itemCount: _notes.length,
                      itemBuilder: (context, index) {
                        final isEditing = _editingIndex == index;

                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          color: isEditing
                              ? Colors.blue.withOpacity(0.1)
                              : null,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Текст заметки
                                Text(
                                  _notes[index],
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: isEditing
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                const SizedBox(height: 8),

                                // Кнопки действий для заметки
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    // Кнопка Редактировать
                                    GestureDetector(
                                      onTap: isEditing
                                          ? null
                                          : () => _startEditing(index),
                                      child: Text(
                                        'Редактировать',
                                        style: TextStyle(
                                          color: isEditing
                                              ? Colors.grey
                                              : Colors.blue,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),

                                    // Кнопка Удалить
                                    GestureDetector(
                                      onTap: () => _deleteNote(index),
                                      child: const Text(
                                        'Удалить',
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
