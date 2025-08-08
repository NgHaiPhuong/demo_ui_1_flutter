import 'package:flutter/cupertino.dart';
import 'package:untitled/models/note.dart';
import 'package:untitled/repository/note_repository.dart';

class NoteViewModel extends ChangeNotifier {
  final NoteRepository repository;

  late List<Note> _notes = [];
  List<Note> get notes => _notes;

  NoteViewModel({NoteRepository? repository})
    : repository = repository ?? NoteRepository();

  Future<List<Note>> getAll() async {
    _notes = await repository.getAll();
    notifyListeners();
    return _notes;
  }

  Future<void> insert(Note note) async {
    await repository.insert(note);
    notifyListeners();
  }

  Future<void> update(Note note) async {
    await repository.update(note);
    notifyListeners();
  }

  Future<void> delete(Note note) async {
    await repository.delete(note);
    await getAll();
    notifyListeners();
  }
}
