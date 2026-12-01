import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'DatabaseZeroGoalTracker.db');
    return openDatabase(
        path, 
        version: 1,
        onCreate: (db, version) async {
            await db.execute('''
                CREATE TABLE notes(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                title TEXT NOT NULL,
                description TEXT,
                created_at INTEGER NOT NULL,
                updated_at INTEGER NOT NULL
                )
            ''');
            await db.execute('''
            CREATE TABLE subtasks(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            note_id INTEGER NOT NULL,
            title TEXT NOT NULL,
            is_done INTEGER DEFAULT 0,
            FOREIGN KEY (note_id) REFERENCES notes(id) ON DELETE CASCADE
            )
        ''');

        await db.execute('CREATE INDEX idx_subtasks_note_id ON subtasks(note_id)');
        },

    );
}

class Note {
    final int? id;
    final String title;
    final String? description;
    final int createdAt;
    final int updatedAt;

    Note({
        this.id, 
        required this.title,
        this.description,
        required this.createdAt,
        required this.updatedAt,
    });

    Map<String, dynamic> toMap() => {
        'id': id,
        'title':title,
        'conent':description,
        'created_at':createdAt,
        'updated_at':updatedAt
    };

    factory Note.fromMap(Map<String, dynamic> map) => Note(
        id: map['id'] as int?,
        title: map['title'] as String,
        description: map['description'] as String?,
        createdAt: map['created_at'] as int,
        updatedAt:  map['updated_at'] as int,
    );

    Note copyWith({int? id, String? title, String? description, int? createdAt, int? updatedAt}) {
        return Note(
            id: id ?? this.id,
            title: title ?? this.title,
            description: description ?? this.description,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt, 
        );
    }
}

class NoteDao{
    final Database db;
    NoteDao(this.db);

    Future<int> insert(Note note) async {
        return await db.insert('notes', note.toMap());
    }

    Future<List<Note>> getAll() async {
        final maps = await db.query('notes', orderBy: 'created_at DESC');
        return maps.map((m) => Note.fromMap(m)).toList();
    }

    Future<Note?> getByIId(int id) async {
        final maps = await db.query('notes', where: 'id = ?', whereArgs: [id]);
        if (maps.isEmpty) return null;
        return Note.fromMap(maps.first);
    }

    Future<int> update(Note note) async {
        final updateNote = note.copyWith(
            updatedAt: DateTime.now().microsecondsSinceEpoch);
        return await db.update(
            'notes', 
            updateNote.toMap(),
            where: 'id = ?',
            whereArgs: [note.id],
            );
        }

        Future<int> deleted(int id) async {
            return db.delete('notes', where: 'id = ?', whereArgs: [id]);
        }

        Future<void> close() async => await db.close();
    }


    // Для subtasks - аналогично, заменить notes на subtasks и поля.