import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled/viewmodels/note_viewmodel.dart';

import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = NoteViewModel();
        vm.getAll();
        return vm;
      },
      child: MaterialApp(
        title: 'DANH SÁCH GHI CHÚ',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyanAccent),
          // primarySwatch: Colors.teal,
        ),
        home: const MyHomePage(title: 'DANH SÁCH GHI CHÚ'),
      ),
    );
  }
}
