import 'package:flutter/material.dart';
import 'package:goal_tracker/DBHelper/DBHelper.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<TASK> _notes = [];
  NoteDao? _dao;

  @override
  void initState() {
    super.initState();
    _initDB();
    _searchController.addListener(_onSearchChanged);
  }

  Future<void> _initDB() async {
    final db = await initDB();
    _dao = NoteDao(db);
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final notes = await _dao!.getAll();
    setState(() => _notes = notes);
  }

  void _onSearchChanged() async {
    final query = _searchController.text;
    if (query.isEmpty) {
      _loadNotes();
    } else {
      final results = await _dao!.search(query);
      setState(() => _notes = results);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //AppBar
      appBar: AppBar(
        backgroundColor: Color(0xffFFFFFF),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        shadowColor: Colors.black.withValues(alpha: 0.25),
        elevation: 2,
        // Поисковой виджет
        title: Container(
          height: 48,
          margin: EdgeInsetsGeometry.only(bottom: 4),
          padding: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: const Color(0xffF7F7F7),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              // Тень виджета
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          // Централизованный текстовый ввод
          child: Center(
            child: TextField(
            
            controller: _searchController,
            decoration: InputDecoration.collapsed(
              hintText: 'Поиск целей...',
              hintStyle: TextStyle(color: Color(0xff9F8A8A), fontSize: 14),
               
            ),
            
          ),)
        ),
      ),
      backgroundColor: Color(0xffF8FAFC),
      body: ListView.builder(
        itemCount: _notes.length,
        itemBuilder: (context, index) {
          final note = _notes[index];
          return ListTile(
            title: Text(note.title),
            subtitle: Text(note.content ?? ''),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () async {
                await _dao!.deleted(note.id!);
                _loadNotes();
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff2563EB),
        onPressed: () {
          // Добавить новую заметку
        },
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}