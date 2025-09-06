import 'package:flutter/material.dart';
import 'package:gestiondenote/widgets/note_card.dart';
import 'package:gestiondenote/widgets/notes_edit_dialog.dart';
import 'package:gestiondenote/services/database_service.dart';
import 'package:gestiondenote/models/note.dart';

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  final TextEditingController _addNoteController = TextEditingController();
  final DatabaseService _dbService = DatabaseService();
  late Future<List<Note>> _notesFuture;

  @override
  void initState() {
    super.initState();
    _notesFuture = _dbService.getNotes();
  }

  void _addNote() async {
    if (_addNoteController.text.isNotEmpty) {
      final newNote = Note(
        title: 'Nouvelle Note',
        content: _addNoteController.text,
      );
      await _dbService.insertNote(newNote);
      setState(() {
        _notesFuture = _dbService.getNotes(); // Recharger les notes
      });
      _addNoteController.clear();
    }
  }

  void _editNote(Note note, String newContent) async {
    final updatedNote = Note(
      id: note.id,
      title: note.title,
      content: newContent,
    );
    await _dbService.updateNote(updatedNote);
    setState(() {
      _notesFuture = _dbService.getNotes();
    });
  }

  void _deleteNote(int id) async {
    await _dbService.deleteNote(id);
    setState(() {
      _notesFuture = _dbService.getNotes();
    });
  }

  // Fonction _showDeleteDialog déplacée ici
  void _showDeleteDialog(Note note) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmer la suppression'),
          content: Text(
            'Êtes-vous sûr de vouloir supprimer la note "${note.content}" ?',
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Annuler'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: const Text('Supprimer'),
              onPressed: () {
                _deleteNote(note.id!);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Liste des Notes', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _addNoteController,
                    decoration: const InputDecoration(
                      hintText: "Ajouter une note...",
                    ),
                  ),
                ),
                IconButton(icon: const Icon(Icons.add), onPressed: _addNote),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Note>>(
              future: _notesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Erreur : ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Aucune note trouvée.'));
                } else {
                  return ListView.builder(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      final note = snapshot.data![index];
                      return NoteCard(
                        note: note.content,
                        onEdit: () {
                          showEditNoteDialog(context, note.content, (
                            newContent,
                          ) {
                            _editNote(note, newContent);
                          });
                        },
                        onDelete: () => _showDeleteDialog(note),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}





/*import 'package:flutter/material.dart';
import '../widgets/note_card.dart';
import '../widgets/notes_edit_dialog.dart';

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  // Liste de notes temporaire pour le prototypage
  List<String> notes = [
    "Je dois apprendre les Widgets Flutter",
    "Je dois faire un peu de sport",
  ];
  final TextEditingController _addNoteController = TextEditingController();

  void _addNote() {
    if (_addNoteController.text.isNotEmpty) {
      setState(() {
        notes.add(_addNoteController.text);
      });
      _addNoteController.clear();
    }
  }

  void _editNote(int index, String newNote) {
    setState(() {
      notes[index] = newNote;
    });
  }

  void _deleteNote(int index) {
    setState(() {
      notes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Liste des Notes", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _addNoteController,
                    decoration: const InputDecoration(
                      hintText: "Ajouter une note...",
                    ),
                  ),
                ),
                IconButton(icon: const Icon(Icons.add), onPressed: _addNote),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                return NoteCard(
                  note: notes[index],
                  onEdit: () {
                    showEditNoteDialog(context, notes[index], (newNote) {
                      _editNote(index, newNote);
                    });
                  },
                  onDelete: () => _deleteNote(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
*/