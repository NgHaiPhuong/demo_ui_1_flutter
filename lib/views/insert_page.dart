import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled/models/note.dart';
import 'package:untitled/viewmodels/note_viewmodel.dart';

class InsertNotePage extends StatefulWidget {
  const InsertNotePage({super.key, required this.title, required this.index});

  final String title;
  final int index;

  @override
  State<StatefulWidget> createState() => _InsertNotePage();
}

class _InsertNotePage extends State<InsertNotePage> {

  late TextEditingController _titleController;
  late TextEditingController _noteController;

  @override
  void initState() {
    super.initState();

    if(widget.index != -1) {
      final note = context.read<NoteViewModel>().notes[widget.index];
      _titleController = TextEditingController(text: note.title);
      _noteController = TextEditingController(text: note.note);
    } else {
      _titleController = TextEditingController();
      _noteController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NoteViewModel>();
    int index = widget.index;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          index != -1 ? 'Chỉnh sửa ghi chú' : 'Thêm ghi chú',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.fromLTRB(0, 16, 0, 0),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Tiêu đề",
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: "Nhập tiêu đề",
                labelText: "Tiêu đề",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _noteController,
              decoration: InputDecoration(
                hintText: "Nhập ghi chú",
                labelText: "Ghi chú",
                prefixIcon: Icon(Icons.note),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.maxFinite,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.all(16),
                ),
                onPressed: () async {
                  List<Note> list = await vm.getAll();
                  print(list.length);

                  if (index != -1) {
                    Note note = Note(
                      id: vm.notes[widget.index].id,
                      title: _titleController.text,
                      note: _noteController.text,
                    );
                    await vm.update(note);
                  } else {
                    Note note = Note(
                      id: DateTime.now().microsecond.toInt(),
                      title: _titleController.text,
                      note: _noteController.text,
                    );
                    await vm.insert(note);
                  }

                  List<Note> list1 = await vm.getAll();
                  print(list1.length);
                  if (mounted) Navigator.pop(context);
                },
                child: Text(
                  "Lưu",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
