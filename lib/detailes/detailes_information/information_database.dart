import 'package:school/detailes/detailes_controller_infor_stu.dart';
import 'package:flutter/material.dart';
import 'package:school/detailes/detailes_information/detailes_function.dart';
import '../../servers/data_base.dart';
import '../../main.dart';

class DetailesInformationDataBase {
  final DetailesControllerStudents students;
  final DetailesControllerInforStu introduction;
  final DetailesControllerNotice notice;
  DetailesInformationDataBase({
    required this.students,
    required this.introduction,
    required this.notice,
  });
  
  final db = DBstudents();

  Future<void> loadIntroduction() async {
    final all = await db.getAllStudents(table: 'introduction');
    
    final filtered = all.firstWhere(
      (r) => (r['firstName']) == students.firstName && (r['baseNumber']) == students.baseNumber,
      orElse: () => {},
    );

    if (filtered.isNotEmpty) {
      introduction.
      fromMap(filtered);
    }
  }

  Future<void> loadNotice() async {
    final allnotice = await db.getAllStudents(table: 'notice');
    final filterednotice = allnotice.firstWhere(
      (r) => (r['studentid']) == students.id,
      orElse: () => {},
    );
  
    if (filterednotice.isNotEmpty) {
      notice.fillfromMap(filterednotice);
    }
  }

  

  Future<void> databaseUPorIN() async {
    final allnotice = await db.getAllStudents(table: 'notice');
    final existsnotice = allnotice.any((r) => (r['studentid']) == students.id);
    if (!existsnotice) {
      final calculate = Calculate(scores: notice);
      calculate.totalFromThreeYears();
      await db.insertStudent(table: 'notice', student: notice.toMap(fatherName: introduction.fatherName.text));
       messengerKey.currentState
        ?..removeCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('Save (id: ${students.id})')));
    
    } else {
      final calculate = Calculate(scores: notice);
      calculate.totalFromThreeYears();
      await db.updateStudent(
        table: 'notice',
        where: 'studentid',
        value: students.id,
        student: notice.toMap(fatherName: introduction.fatherName.text),
      );
       messengerKey.currentState
        ?..removeCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('Updated (id: ${students.id})')));
    }
  }
}
