import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:school/detailes/detailes_class/detailes_class.dart';
import 'package:school/detailes/detailes_controller_infor_stu.dart';
import 'package:school/servers/data_base.dart';

class ClassProvider extends ChangeNotifier {
  List<ClassesItem> _items = [];
  bool _isLoading = true;

  List<ClassesItem> get items => _items;
  bool get isLoading => _isLoading;

  Future<void> loadFromDb() async {
    _isLoading = true;
    final db = DBstudents();
    final all = await db.getAllStudents(table: 'classes');

    _items = all
        .map(
          (item) => ClassesItem(
            className: item['className'] as int,
            id: item['id'] as int,
            year: item['year'] as int,
          ),
        )
        .toList();

    _isLoading = false;
    notifyListeners();
  }

  void refreshAfterAdd() {
    loadFromDb();
  }
}

class StudentProvider extends ChangeNotifier {
  List<DetailesControllerStudents> _items = [];
  bool _isLoading = true;
  List<String>? firstName;
  List<String>? baseNumber;
  List<DetailesControllerStudents> get items => _items;
  bool get isLoading => _isLoading;

  Future<void> loadFromDb() async {
    _isLoading = true;
    Future.microtask(() => notifyListeners());
    final db = DBstudents();
    final all = await db.getAllStudents(table: 'students');

    _items = all
        .map((item) => DetailesControllerStudents.fromMap(item))
        .toList();

    final firstNames = await db.getFromColumn(
      table: "introduction",
      column: "firstName",
    );
    firstName = firstNames.map((e) => e['firstName'] as String).toList();

    final baseNumbers = await db.getFromColumn(
      table: "introduction",
      column: "baseNumber",
    );
    baseNumber = baseNumbers.map((e) => e['baseNumber'] as String).toList();
    _isLoading = false;

    notifyListeners();
  }

  void refreshAfterAdd() {
    loadFromDb();
  }
}

class HomeProvider extends ChangeNotifier {
  HomeDashboardData? _data;
  bool _isLoading = false;
  HomeDashboardData? get data => _data;
  bool get isLoading => _isLoading;

  Future<void> fetchAllData() async {
    _isLoading = true;
    notifyListeners();
    final db = DBstudents();
    await db.database;
    final results = await Future.wait([
      db.getAllStudents(table: 'students'),
      db.getAllStudents(table: 'introduction'),
      db.getAllStudents(table: 'notice'),
      db.getAllStudents(table: 'users'),
    ]);

    final studentsList = results[0];
    final introList = results[1];
    final noticeList = results[2];
    final usersList = results[3];

    List<double> topScores = noticeList
        .map((s) => (s['total'] as num).toDouble())
        .toSet()
        .toList()
        .sorted((b, a) => a.compareTo(b))
        .take(10)
        .toList();

    final elites = noticeList
        .where(
          (s) =>
              [10, 11, 12].contains(s['className'] as int) &&
              topScores.contains((s['total'] as num).toDouble()),
        )
        .toList();

    elites.sort((a, b) => (b['total'] as num).compareTo(a['total'] as num));

    String doumentPath = await (getApplicationDocumentsDirectory()).then(
      (dir) => dir.path,
    );

    _data = HomeDashboardData(
      totalStudents: studentsList,
      totalIntroduction: introList,
      elites: elites,
      users: usersList,
      documentPath: doumentPath,
    );
    _isLoading = false;
    notifyListeners();
  }

  void refreshAfterAdd() {
    fetchAllData();
  }
}

class HomeDashboardData {
  final List<Map<String, dynamic>> totalStudents;
  final List<Map<String, dynamic>> totalIntroduction;
  final List<Map<String, dynamic>> elites;
  final List<Map<String, dynamic>> users;
  final String documentPath;

  HomeDashboardData({
    required this.totalStudents,
    required this.totalIntroduction,
    required this.elites,
    required this.users,
    required this.documentPath,
  });
}

