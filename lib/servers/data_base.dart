import 'dart:typed_data';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'dart:io';
import 'package:file_picker/file_picker.dart';

class DBstudents {
  static final DBstudents _instance = DBstudents._internal();
  factory DBstudents() => _instance;
  DBstudents._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static void resetDatabase() {
    _db = null;
  }

  Future<Database> _initDB() async {
    final folderPath = await getApplicationSupportDirectory();
    final pathFolder = join(folderPath.path, '.AppData');
    final Directory dbFolder = Directory(pathFolder);

    if (!await dbFolder.exists()) {
      await dbFolder.create(recursive: true);
      if (Platform.isWindows) {
        await Process.run('attrib', ['+h', pathFolder]);
      }
    }
    final path = join(pathFolder, 'my_school.xyz');
    // final databasesPath = await getDatabasesPath();
    // final path = join(databasesPath, 'my_school.xyz');
    return await openDatabase(
      path,
      version: 1,

      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },

      onCreate: (db, version) async {
        await db.execute('''
  CREATE TABLE years(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    year INTEGER NOT NULL UNIQUE 
  );
''');

        await db.execute('''
  CREATE TABLE classes(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    yearid INTEGER NOT NULL,
    year INTEGER NOT NULL,
    className INTEGER NOT NULL,
    UNIQUE(year, className),
    FOREIGN KEY (yearid) REFERENCES years(id)
      ON UPDATE CASCADE
      ON DELETE CASCADE
  );
''');

        await db.execute('''
  CREATE TABLE students(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    classid INTEGER NOT NULL,
    year INTEGER NOT NULL,
    className INTEGER NOT NULL,
    firstName TEXT,
    baseNumber TEXT,
    FOREIGN KEY (classid) REFERENCES classes(id)
     ON UPDATE CASCADE
     ON DELETE CASCADE
  );
''');

        await db.execute('''
     CREATE TABLE introduction(
     id INTEGER PRIMARY KEY AUTOINCREMENT,
     firstName TEXT,
     baseNumber TEXT,
     lastName TEXT,
     gender TEXT,
     age TEXT,
     studentPhone TEXT,
     fatherName TEXT,
     grandFather TEXT,
     uncleName TEXT,
     cousinName TEXT,
     relativePhone TEXT,
     address TEXT,
     note TEXT,
     image1 TEXT,
     image2 TEXT,
     image3 TEXT
  );
''');

        await db.execute('''
      CREATE TABLE notice(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      studentid INTEGER NOT NULL,
      year INTEGER NOT NULL,
      className INTEGER NOT NULL,
      firstName TEXT,
      fatherName TEXT,
      baseNumber TEXT,
      fquran INTEGER,
      freligion INTEGER,
      fdari INTEGER,
      fmath INTEGER,
      fscience INTEGER,
      fchemistry INTEGER,
      fbiology INTEGER,
      fphysics INTEGER,
      fenglish INTEGER,
      fpashto INTEGER,
      fhistory INTEGER,
      fcomputer INTEGER,
      fgeography INTEGER,
      farabic INTEGER,
      fgeology INTEGER,
      flifeSkills INTEGER,
      fart INTEGER,
      fgoodwrite INTEGER,
      fsport INTEGER,
      fethics INTEGER,
      ftotal INTEGER,
      fpercentage INTEGER,
      fresult TEXT,
      fdegree TEXT,
      
      squran INTEGER,
      sreligion INTEGER,
      sdari INTEGER,
      smath INTEGER,
      sscience INTEGER,
      schemistry INTEGER,
      sbiology INTEGER,
      sphysics INTEGER,
      senglish INTEGER,
      spashto INTEGER,
      shistory INTEGER,
      scomputer INTEGER,
      sgeography INTEGER,
      sarabic INTEGER,
      sgeology INTEGER,
      slifeSkills INTEGER,
      sart INTEGER,
      sgoodwrite INTEGER,
      ssport INTEGER,
      sethics INTEGER,
      stotal INTEGER,
      spercentage INTEGER,
      sresult TEXT,
      sdegree TEXT,


      firsthalfpresent INTEGER,
      firsthalfabsent INTEGER,
      firsthalfpatient INTEGER,
      firsthalfpermission INTEGER,
      secondhalfpresent INTEGER,
      secondhalfabsent INTEGER,
      secondhalfpatient INTEGER,
      secondhalfpermission INTEGER,
      tpresent INTEGER,
      tabsent INTEGER,
      tpatient INTEGER,
      tpermission INTEGER,

      tquran INTEGER,
      treligion INTEGER,
      tdari INTEGER,
      tmath INTEGER,
      tchemistry INTEGER,
      tbiology INTEGER,
      tphysics INTEGER,
      tenglish INTEGER,
      tcomputer INTEGER,
      thistory INTEGER,
      tgeography INTEGER,
      tpashto INTEGER,
      tgeology INTEGER,
      tsport INTEGER,
      tethics INTEGER,
      tscience INTEGER,
      tarabic INTEGER,
      tlifeskills INTEGER,
      tart INTEGER,
      tgoodwrite INTEGER,
      total INTEGER,
      tpercentage INTEGER,
      officeNote TEXT,
      FOREIGN KEY (studentid) REFERENCES students(id)
       ON UPDATE CASCADE
       ON DELETE CASCADE
  );
  ''');

        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY NOT NULL,
            update_status TEXT,
            user_name TEXT NOT NULL,
            password TEXT NOT NULL,
            location_school TEXT NOT NULL,
            school_name TEXT NOT NULL,
            manager_name TEXT NOT NULL,
            phone_number TEXT NOT NULL,
            email TEXT NOT NULL,
            time DATE NOT NULL,
            user_status INTEGER NOT NULL DEFAULT 0,
            warning TEXT,
            theme Text,
            language Text
          )
          ''');

        await db.execute('''
  CREATE TRIGGER update_years_in_class
AFTER UPDATE OF year ON years
BEGIN
  UPDATE classes
  SET year = NEW.year
  WHERE yearid = NEW.id;
END;
''');

        await db.execute('''
  CREATE TRIGGER update_classandyear_in_students
AFTER UPDATE OF year, className ON classes
BEGIN
  UPDATE students
  SET year = NEW.year, className = NEW.className
  WHERE classid = NEW.id;
END;
''');

        await db.execute('''
     CREATE TRIGGER students_update_sync_introduction
AFTER UPDATE OF firstName, baseNumber ON introduction
BEGIN
  UPDATE students
  SET
    firstName = NEW.firstName,
    baseNumber = NEW.baseNumber
  WHERE
    firstName = OLD.firstName
    AND baseNumber = OLD.baseNumber;
END;
''');

        await db.execute('''
      CREATE TRIGGER update_firstname_basenumber_fatherName_in_notice
      AFTER UPDATE OF firstName, baseNumber, fatherName ON introduction
      BEGIN
        UPDATE notice
        SET 
          firstName = NEW.firstName,
          baseNumber = NEW.baseNumber,
          fatherName = NEW.fatherName
       WHERE
          firstName = OLD.firstName
          AND baseNumber = OLD.baseNumber;
      END;
      ''');

        await db.execute('''
        CREATE TRIGGER update_classname_year_in_notice
        AFTER UPDATE OF className, year ON students
        BEGIN
          UPDATE notice
          SET 
            className = NEW.className,
            year = NEW.year
          WHERE 
            studentid = NEW.id;
        END;
        ''');
      },
    );
  }

  Future<int> insertStudent({
    required String table,
    required Map<String, dynamic> student,
  }) async {
    try {
      final db = await database;
      return await db.insert(table, student);
    } catch (e) {
      return -1;
    }
  }

  Future<dynamic> updateStudent({
    required String table,
    required String where,
    required dynamic value,
    required Map<String, dynamic> student,
  }) async {
    try {
      final db = await database;
      db.update(table, student, where: '$where = ?', whereArgs: [value]);
      return value;
    } catch (e) {
      return null;
    }
  }

  Future<dynamic> updateIntroduction({
    required String table,
    required String where1,
    required String where2,
    required dynamic value1,
    required dynamic value2,
    required Map<String, dynamic> student,
  }) async {
    try {
      final db = await database;
      db.update(
        table,
        student,
        where: '$where1 = ? AND $where2 = ?',
        whereArgs: [value1, value2],
      );
      return value2;
    } catch (e) {
      return null;
    }
  }

  Future<int> deleteStudent({
    required String table,
    required dynamic where,
    required dynamic value,
  }) async {
    try {
      final db = await database;
      return await db.delete(table, where: '$where = ?', whereArgs: [value]);
    } catch (e) {
      return -1;
    }
  }

  Future<List<Map<String, dynamic>>> getAllStudents({
    required String table,
  }) async {
    try {
      final db = await database;
      return await db.query(table, orderBy: 'id DESC');
    } catch (e) {
      return [];
    }
  }

  // Future<int> insertStudent({
  //   required String table,
  //   required Map<String, dynamic> student,
  // }) async {
  //   final db = await database;
  //   return await db.insert(table, student);
  // }

  // Future<dynamic> updateStudent({
  //   required String table,
  //   required String where,
  //   required dynamic value,
  //   required Map<String, dynamic> student,
  // }) async {
  //   final db = await database;
  //   db.update(table, student, where: '$where = ?', whereArgs: [value]);
  //   return value;
  // }

  // Future<dynamic> updateIntroduction({
  //   required String table,
  //   required String where1,
  //   required String where2,
  //   required dynamic value1,
  //   required dynamic value2,
  //   required Map<String, dynamic> student,
  // }) async {
  //   final db = await database;
  //   db.update(
  //     table,
  //     student,
  //     where: '$where1 = ? AND $where2 = ?',
  //     whereArgs: [value1, value2],
  //   );
  // }

  // Future<int> deleteStudent({
  //   required String table,
  //   required dynamic where,
  //   required dynamic value,
  // }) async {
  //   final db = await database;
  //   return await db.delete(table, where: '$where = ?', whereArgs: [value]);
  // }

  // Future<List<Map<String, dynamic>>> getAllStudents({
  //   required String table,
  // }) async {
  //   final db = await database;
  //   return await db.query(table, orderBy: 'id DESC');
  // }

  Future<void> deleteAll({required String table}) async {
    try {
      final db = await database;
      await db.delete(table);
    } catch (e) {}
  }

  Future<List<Map<String, dynamic>>> getFromColumn({
    required String table,
    required String column,
  }) async {
    try {
      final db = await database;
      try {
        return await db.rawQuery('SELECT $column FROM $table');
      } catch (e) {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  Future<bool> existsFile() async {
    try {
      final path = File((await database).path);
      if (await path.exists()) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  Future<void> closeDB() async {
    try {
      if (_db != null) await _db!.close();
      _db = null;
    } catch (e) {}
  }
}

Future<bool> exportDatabase(Function(double) onProgress) async {
  try {
    onProgress(0.1);
    sleep(Duration(milliseconds: 30));
    final dbStudent = DBstudents();
    final db = await dbStudent.database;
    final String currentPath = db.path;

    String? outputPath = await FilePicker.platform.saveFile(
      dialogTitle: 'Save Backup File',
      fileName:
          'school_backup_${DateTime.now().year}_${DateTime.now().month}_${DateTime.now().day}.pyer',
      type: FileType.any,
    );

    if (outputPath == null) {
      return false;
    }

    await dbStudent.closeDB();

    File sourceFile = File(currentPath);
    final Uint8List fileBytes = await sourceFile.readAsBytes();
    onProgress(0.5);
    sleep(Duration(milliseconds: 30));
    final key = enc.Key.fromUtf8('my32charstrigkeydatabasep@ssw0rd');
    final iv = enc.IV.fromUtf8('16char_iv_string');
    final encrypter = enc.Encrypter(enc.AES(key));
    final encrypted = encrypter.encryptBytes(fileBytes, iv: iv);
    onProgress(0.8);
    sleep(Duration(milliseconds: 30));
    final File targetPath = File(outputPath);
    await targetPath.writeAsBytes(encrypted.bytes);
    onProgress(1);
    sleep(Duration(milliseconds: 30));
    return true;
  } catch (e) {
    return false;
  } finally {
    await DBstudents().database;
  }
}

Future<String> importAndMergeDatabase(Function(double) onProgress) async {
  Database? backupDb;
  File? tempFile;
  onProgress(0.1);
  sleep(Duration(milliseconds: 30));
  try {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result == null) return "Canceled";

    File backupPathEncrypted = File(result.files.single.path!);
    Uint8List encryptedBytes = await backupPathEncrypted.readAsBytes();
    onProgress(0.3);
    sleep(Duration(milliseconds: 30));
    final key = enc.Key.fromUtf8('my32charstrigkeydatabasep@ssw0rd');
    final iv = enc.IV.fromUtf8('16char_iv_string');
    final encrypter = enc.Encrypter(enc.AES(key));
    final List<int> decryptedBytes = encrypter.decryptBytes(
      enc.Encrypted(encryptedBytes),
      iv: iv,
    );
    onProgress(0.5);
    sleep(Duration(milliseconds: 30));
    final tempDir = await getTemporaryDirectory();
    final tempPath = '${tempDir.path}/temp_db_for_import.xyz';
    tempFile = File(tempPath);
    await tempFile.writeAsBytes(decryptedBytes);
    onProgress(0.6);
    sleep(Duration(milliseconds: 30));
    final dbStudent = DBstudents();
    final mainDb = await dbStudent.database;

    backupDb = await openDatabase(tempPath, readOnly: true);

    await mainDb.transaction((txn) async {
      List<Map> backupYears = await backupDb!.query('years');

      for (var yRow in backupYears) {
        List<Map> exist = await txn.query(
          'years',
          where: 'year = ?',
          whereArgs: [yRow['year']],
        );

        if (exist.isEmpty) {
          await txn.insert('years', {'year': yRow['year']});
        }
      }
      onProgress(0.7);
      sleep(Duration(milliseconds: 30));
      List<Map> backupClasses = await backupDb.query('classes');

      for (var cRow in backupClasses) {
        List<Map> targetYear = await txn.query(
          'years',
          columns: ['id'],
          where: 'year = ?',
          whereArgs: [cRow['year']],
        );

        if (targetYear.isNotEmpty) {
          int newYearId = targetYear.first['id'];

          List<Map> existClass = await txn.query(
            'classes',
            where: 'year = ? AND className = ?',
            whereArgs: [cRow['year'], cRow['className']],
          );

          if (existClass.isEmpty) {
            await txn.insert('classes', {
              'yearid': newYearId,
              'year': cRow['year'],
              'className': cRow['className'],
            });
          }
        }
      }
      onProgress(0.8);
      sleep(Duration(milliseconds: 30));
      List<Map> backupStudents = await backupDb.query('students');

      for (var sRow in backupStudents) {
        List<Map> targetClass = await txn.query(
          'classes',
          columns: ['id'],
          where: 'year = ? AND className = ?',
          whereArgs: [sRow['year'], sRow['className']],
        );

        if (targetClass.isNotEmpty) {
          int newClassId = targetClass.first['id'];

          List<Map> existStudent = await txn.query(
            'students',
            where:
                'year = ? AND className = ? AND firstName = ? AND baseNumber = ?',
            whereArgs: [
              sRow['year'],
              sRow['className'],
              sRow['firstName'],
              sRow['baseNumber'],
            ],
          );

          if (existStudent.isEmpty) {
            await txn.insert('students', {
              'classid': newClassId,
              'year': sRow['year'],
              'className': sRow['className'],
              'firstName': sRow['firstName'],
              'baseNumber': sRow['baseNumber'],
            });
          }
        }
      }
      onProgress(0.9);
      sleep(Duration(milliseconds: 30));
      List<Map> backupIntro = await backupDb.query('introduction');

      for (var iRow in backupIntro) {
        List<Map> existIntro = await txn.query(
          'introduction',
          where: 'firstName = ? AND baseNumber = ?',
          whereArgs: [iRow['firstName'], iRow['baseNumber']],
        );

        if (existIntro.isEmpty) {
          Map<String, dynamic> newIntro = Map.from(iRow);
          newIntro.remove('id');
          await txn.insert('introduction', newIntro);
        }
      }
      onProgress(0.95);
      sleep(Duration(milliseconds: 30));
      List<Map> backupNotices = await backupDb.query('notice');

      for (var nRow in backupNotices) {
        List<Map> targetStudent = await txn.query(
          'students',
          columns: ['id'],
          where:
              'firstName = ? AND baseNumber = ? AND year = ? AND className = ?',
          whereArgs: [
            nRow['firstName'],
            nRow['baseNumber'],
            nRow['year'],
            nRow['className'],
          ],
        );

        if (targetStudent.isNotEmpty) {
          int newStudentId = targetStudent.first['id'];

          List<Map> existNotice = await txn.query(
            'notice',
            where: 'studentid = ?',
            whereArgs: [newStudentId],
          );

          if (existNotice.isEmpty) {
            Map<String, dynamic> newNotice = Map.from(nRow);
            newNotice.remove('id');
            newNotice['studentid'] = newStudentId;
            await txn.insert('notice', newNotice);
          }
        }
      }
    });
    onProgress(1);
    sleep(Duration(milliseconds: 30));
    return "Success";
  } catch (e) {
    return "Error: $e";
  } finally {
    if (backupDb != null) await backupDb.close();
    if (tempFile != null && await tempFile.exists()) {
      await tempFile.delete();
    }
  }
}
