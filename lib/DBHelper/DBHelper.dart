// ignore_for_file: file_names

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'DatabaseZeroGoalTracker.db');
    return openDatabase(
        path, 
        version: 2,
        onCreate: (db, version) async {
            await db.execute('''
            CREATE TABLE tasks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            subtitle TEXT,
            created_at DATETIME NOT NULL
            )
        ''');

        await db.execute('');
        
        },
        onUpgrade: (db, oldVersion, newVersion) async {
          if (oldVersion < 2) { //version: 2
            await db.execute('''
            DROP TABLE notes
            ''');
            await db.execute('''
                DROP TABLE subtasks
            ''');
            await db.execute('''
                CREATE TABLE tasks (
                 id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            subtitle TEXT,
            created_at DATETIME NOT NULL
            )
            ''');
            
          }
        }
    );
}

class TASK {
    final int? id;
    final String title;
    final String? subtitle;
    final int createdAt;

    TASK({
        this.id, 
        required this.title,
        this.subtitle,
        required this.createdAt,
    });

    Map<String, dynamic> toMap() => {
        'id': id,
        'title':title,
        'subtitle':subtitle,
        'created_at':createdAt,
    };

    factory TASK.fromMap(Map<String, dynamic> map) => TASK(
        id: map['id'] as int?,
        title: map['title'] as String,
        subtitle: map['subtitle'] as String?,
        createdAt: map['created_at'] as int,
    );

  String? get content => null;

    TASK copyWith({int? id, String? title, String? description, int? createdAt, int? updatedAt}) {
        return TASK(
            id: id ?? this.id,
            title: title ?? this.title,
            subtitle: subtitle ?? subtitle,
            createdAt: createdAt ?? this.createdAt,
        );
    }
}

class NoteDao{
    final Database db;
    NoteDao(this.db);

    Future<int> insert(TASK note) async {
        return await db.insert('tasks', note.toMap());
    }

    Future<List<TASK>> getAll() async {
        final maps = await db.query('tasks', orderBy: 'created_at DESC');
        return maps.map((m) => TASK.fromMap(m)).toList();
    }

    Future<TASK?> getById(int id) async {
        final maps = await db.query('tasks', where: 'id = ?', whereArgs: [id]);
        if (maps.isEmpty) return null;
        return TASK.fromMap(maps.first);
    }

    Future<int> update(TASK note) async {
        final updateNote = note.copyWith(
            updatedAt: DateTime.now().microsecondsSinceEpoch);
        return await db.update(
            'tasks', 
            updateNote.toMap(),
            where: 'id = ?',
            whereArgs: [note.id],
            );
        }

        Future<List<TASK>> search(String query) async {
          final maps = await db.query(
            'tasks',
            where: 'title LIKE ?',
            whereArgs: ['%query%'],
            orderBy: 'created_at DESC',
          );
          return maps.map((m) => TASK.fromMap(m)).toList();
        }
        
        Future<int> deleted(int id) async {
            return db.delete('tasks', where: 'id = ?', whereArgs: [id]);
        }

        Future<void> close() async => await db.close();

      
    }
    


    // Для subtasks - аналогично, заменить notes на subtasks и поля.

    