// ignore_for_file: file_names

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:goal_tracker/model/task_model.dart';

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

    