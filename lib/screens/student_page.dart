import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:school/detailes/detailes_class/detailes_class.dart';
import 'package:school/detailes/detailes_controller_infor_stu.dart';
import 'package:school/theme/app_theme.dart';
import 'package:school/widgets/custom_search_text.dart';
import 'package:school/widgets/providers.dart';
import '/servers/data_base.dart';
import '/widgets/coustom_container_button.dart';
import 'scores_students_page.dart';

class StudentPage extends StatefulWidget {
  final ClassesItem cItem;
  const StudentPage({super.key, required this.cItem});

  @override
  State<StudentPage> createState() {
    return _StudentPageState();
  }
}

class _StudentPageState extends State<StudentPage> {
  final List<DetailesControllerStudents> items = [];
  final db = DBstudents();
  bool _loading = true;
  List<String>? firstName;
  List<String>? baseNumber;

  @override
  void initState() {
    super.initState();
    setState(() {});
    _loadStudents();
  }

  void _loadStudents() async {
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
    final all = await db.getAllStudents(table: "students");
    final filtered = all
        .where(
          (r) =>
              (r['year']) == widget.cItem.year &&
              (r['className']) == widget.cItem.className,
        )
        .toList();
    if (!mounted) return;
    setState(() {
      items.clear();
      items.addAll(
        filtered.map((item) => DetailesControllerStudents.fromMap(item)),
      );
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final decoration = AppTheme.getPremiumCardDecoration(context);
    if (_loading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: true,
          toolbarHeight: 80,
          backgroundColor: Colors.grey,

          title: Center(
            child: Align(
              alignment: Alignment.center,
              child: Text(
                "${'title_student'.tr}  {(${'year'.tr}: ${widget.cItem.year}),(${'class'.tr}: ${classes[widget.cItem.className]})}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: 'floating_add_student'.tr,
          onPressed: () async {
            final map = DetailesControllerStudents(
              year: widget.cItem.year,
              className: widget.cItem.className,
              classid: widget.cItem.id!,
            );
            final id = await db.insertStudent(
              table: 'students',
              student: map.toMap(),
            );
            map.id = id;
            items.add(map);
            if (context.mounted) {
              context.read<StudentProvider>().refreshAfterAdd();
            }
            setState(() {});
          },
          child: Icon(Icons.add, size: 50),
        ),
        body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];

            return Center(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: Stack(
                    children: [
                      CoustomContainerButton(
                        ontap: () {
                          if (!item.isEditing) {
                            Get.to(InformationStudentsPage(students: item));
                          }
                        },
                        width: 600,
                        height: 100,
                        decoration: decoration,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(Icons.school, size: 60),
                            SizedBox(width: 60),
                            if (item.isEditing) ...[
                              SizedBox(
                                width: 400,
                                height: 50,
                                child: Form(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: CustomSearchInput(
                                          hintText: 'first_name'.tr,
                                          dataList: firstName!,
                                          onItemSelected: (value) {
                                            setState(() {
                                              item.firstName = value;
                                              if (item.baseNumber.isNotEmpty) {
                                                db.updateStudent(
                                                  table: 'students',
                                                  where: 'id',
                                                  value: item.id,
                                                  student: item.toMap(),
                                                );
                                                context
                                                    .read<StudentProvider>()
                                                    .refreshAfterAdd();
                                                item.isEditing = false;
                                              } else {
                                                ScaffoldMessenger.of(context)
                                                  ..removeCurrentSnackBar()
                                                  ..showSnackBar(
                                                     SnackBar(
                                                      content: Text(
                                                        'error_student'.tr,
                                                      ),
                                                    ),
                                                  );
                                              }
                                            });
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 20),
                                      Expanded(
                                        child: CustomSearchInput(
                                          hintText: 'base_number'.tr,
                                          dataList: baseNumber!,
                                          onItemSelected: (value) {
                                            setState(() {
                                              item.baseNumber = value;
                                              if (item.firstName.isNotEmpty) {
                                                db.updateStudent(
                                                  table: 'students',
                                                  where: 'id',
                                                  value: item.id,
                                                  student: item.toMap(),
                                                );
                                                context
                                                    .read<StudentProvider>()
                                                    .refreshAfterAdd();
                                                item.isEditing = false;
                                              } else {
                                                ScaffoldMessenger.of(context)
                                                  ..removeCurrentSnackBar()
                                                  ..showSnackBar(
                                                     SnackBar(
                                                      content: Text(
                                                        'error_student'.tr,
                                                      ),
                                                    ),
                                                  );
                                              }
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ] else ...[
                              SizedBox(
                                child: Text(
                                  "(${item.firstName})",
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(width: 20),
                              SizedBox(
                                child: Text(
                                  "[${item.baseNumber}]",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 30,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 560),

                        child: PopupMenuButton<int>(
                          onSelected: (value) {
                            switch (value) {
                              case 1:
                                {
                                  setState(() {
                                    items.removeAt(index);
                                    db.deleteStudent(
                                      table: 'students',
                                      where: 'id',
                                      value: item.id,
                                    );
                                    context
                                        .read<StudentProvider>()
                                        .refreshAfterAdd();
                                  });
                                  break;
                                }
                              case 2:
                                {
                                  setState(() {
                                    item.isEditing = true;
                                  });
                                  break;
                                }
                            }
                          },
                          itemBuilder: (BuildContext context) => [
                             PopupMenuItem(
                              value: 1,
                              child: Text('remove'.tr),
                            ),
                             PopupMenuItem(value: 2, child: Text('edit'.tr)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
