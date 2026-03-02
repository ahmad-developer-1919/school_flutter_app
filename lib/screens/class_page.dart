import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:school/detailes/detailes_class/detailes_class.dart';
import 'package:school/theme/app_theme.dart';
import 'package:school/widgets/providers.dart';
import '../servers/data_base.dart';
import '../widgets/coustom_container_button.dart';
import 'educational_years_page.dart' show EducationItem;
import 'student_page.dart';

class ClassPage extends StatefulWidget {
  final EducationItem yitem;
  const ClassPage({super.key, required this.yitem});

  @override
  State<ClassPage> createState() {
    return _ClassPageState();
  }
}

class _ClassPageState extends State<ClassPage> {
  final List<ClassesItem> items = [];
  final db = DBstudents();
  bool _loading = true;
  @override
  void initState() {
    super.initState();
    _loadFormDb();
  }

  Future<void> _loadFormDb() async {
    final db = DBstudents();
    final database = await db.database;
    final rows = await database.rawQuery(
      'SELECT * FROM classes WHERE year = ?',
      [widget.yitem.year],
    );
    setState(() {
      items.clear();
      items.addAll(
        rows.map(
          (item) => ClassesItem(
            className: item['className'] as int,
            id: item['id'] as int,
            year: item['year'] as int,
          ),
        ),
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
                "${'title_class'.tr} - (${'year'.tr}: ${widget.yitem.year})",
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
          tooltip: 'floating_add_class'.tr,
          onPressed: () async {
            int nextClass = 1;
            while (items.any((item) => item.className == nextClass) &&
                nextClass <= 12) {
              nextClass++;
            }
            if (nextClass <= 12) {
              final id = await db.insertStudent(
                table: 'classes',
                student: {
                  'year': widget.yitem.year,
                  'className': nextClass,
                  'yearid': widget.yitem.id,
                },
              );
              items.add(
                ClassesItem(
                  className: nextClass,
                  id: id,
                  year: widget.yitem.year,
                ),
              );
              context.read<ClassProvider>().refreshAfterAdd();
              setState(() {});
            } else {
              ScaffoldMessenger.of(context)
                ..removeCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.blue,
                    content: Center(
                      child: Text(
                        'error_equal_values'.tr,
                        style: TextStyle(color: Colors.red, fontSize: 25),
                      ),
                    ),
                  ),
                );
            }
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
                            Get.to((StudentPage(cItem: item)));
                          }
                        },
                        width: 600,
                        height: 100,
                        decoration: decoration,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(Icons.class_, size: 60),
                            SizedBox(width: 150),
                            SizedBox(
                              width: 250,
                              height: 50,
                              child: item.isEditing
                                  ? DropdownButton<int>(
                                      isExpanded: true,
                                      value: item.className,
                                      items: classes.entries.map((entry) {
                                        return DropdownMenuItem<int>(
                                          value: entry.key,
                                          child: Text(entry.value),
                                        );
                                      }).toList(),
                                      onChanged: (value) {
                                        if (!(items.any(
                                          (e) =>
                                              e.className == value &&
                                              item.className != e.className,
                                        ))) {
                                          try {
                                            db.updateStudent(
                                              table: 'classes',
                                              where: 'id',
                                              value: item.id,
                                              student: {'className': value},
                                            );
                                            item.className = value!;
                                            context
                                                .read<ClassProvider>()
                                                .refreshAfterAdd();
                                            setState(() {
                                              item.isEditing = false;
                                            });
                                          } catch (e) {}
                                        } else {
                                          ScaffoldMessenger.of(context)
                                            ..removeCurrentSnackBar()
                                            ..showSnackBar(
                                              SnackBar(
                                                backgroundColor: Colors.blue,
                                                content: Text(
                                                  'error_equal_values'.tr,
                                                ),
                                              ),
                                            );
                                        }
                                      },
                                    )
                                  : Text(
                                      "(${classes[item.className]})",
                                      style: TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(
                                left: 94,
                                bottom: 60,
                              ),
                              child: PopupMenuButton<int>(
                                onSelected: (value) {
                                  switch (value) {
                                    case 1:
                                      {
                                        setState(() {
                                          db.deleteStudent(
                                            table: 'classes',
                                            where: 'id',
                                            value: item.id,
                                          );
                                          items.removeAt(index);
                                          context
                                              .read<ClassProvider>()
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
                                  PopupMenuItem(
                                    value: 2,
                                    child: Text('edit'.tr),
                                  ),
                                ],
                              ),
                            ),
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
