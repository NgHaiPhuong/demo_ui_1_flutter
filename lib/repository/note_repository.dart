import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/models/note.dart';

class NoteRepository {
  static const String key = "LIST_NOTE";

  Future<List<Note>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(key);
    if (jsonStr == null || jsonStr.isEmpty) return [];
    // jsonDecode(jsonStr) decode thành 1 List<dynamic>
    final List decode = jsonDecode(jsonStr) as List;
    final notes = decode
        .map((e) => Note.fromJson(Map<String, dynamic>.from(e)))
        .toList();
    return notes;
  }

  Future<void> saveAll(List<Note> list) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = jsonEncode(list.map((e) => e.toJson()).toList());
    await prefs.setString(key, jsonStr);
  }

  Future<void> insert(Note note) async {
    final list = await getAll();
    list.insert(0, note);
    saveAll(list);
  }

  Future<void> update(Note note) async {
    final list = await getAll();
    final idx = list.indexWhere((n) => n.id == note.id);
    if (idx != -1) {
      list[idx] = note;
      await saveAll(list);
    }
  }

  Future<void> delete(Note note) async {
    final list = await getAll();
    list.removeWhere((n) => n.id == note.id);
    saveAll(list);
  }
}
