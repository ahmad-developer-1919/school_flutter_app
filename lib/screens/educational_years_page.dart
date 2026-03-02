import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:school/screens/class_page.dart';
import 'package:school/theme/app_theme.dart';
import '../widgets/coustom_container_button.dart';
import '../servers/data_base.dart';

class EducationItem {
  int? id;
  bool isEditing;
  TextEditingController yearController;
  int year;

  EducationItem({this.isEditing = false, this.year = 1370, this.id})
    : yearController = TextEditingController(text: year.toString());
}

class EducationalYears extends StatefulWidget {
  const EducationalYears({super.key});

  @override
  State<EducationalYears> createState() {
    return _EducationalYearsState();
  }
}

class _EducationalYearsState extends State<EducationalYears> {
  final List<EducationItem> items = [];
  final db = DBstudents();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadYearsFromDb();
  }

  Future<void> _loadYearsFromDb() async {
    final rows = await db.getAllStudents(table: 'years');
    setState(() {
      items.clear();
      items.addAll(
        rows.map(
          (r) => EducationItem(year: r['year'] as int, id: r['id'] as int),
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
    return Scaffold(
      appBar: AppBar(
        elevation: 1.0,
        toolbarHeight: 70,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                Color(0xFFFFC371),
                Color(0xFFFF8A80),
                Color(0xFF8EC5FF),
                Color(0xFFA18AFF),
              ],
              stops: [0.0, 0.35, 0.70, 1.0],
            ),
            color: Colors.white.withValues(alpha: 0.18),
          ),
        ),

        title: Center(
          child: Text(
            'title_year'.tr,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 50,
              color: Colors.black,
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'floating_add_year'.tr,
        heroTag: "Education",
        onPressed: () async {
          int yearcontrol = 1370;
          while (items.any((year) => year.year == yearcontrol)) {
            yearcontrol++;
          }
          final id = await db.insertStudent(
            table: 'years',
            student: {'year': yearcontrol},
          );
          items.add(EducationItem(year: yearcontrol, id: id));
          items.sort((a, b) => b.year.compareTo(a.year));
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
                          Get.to(ClassPage(yitem: item));
                        }
                      },
                      width: 600,
                      height: 100,

                      decoration: decoration,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(Icons.calendar_month_outlined, size: 60),
                          SizedBox(width: 80),
                          item.isEditing
                              ? SizedBox(
                                  width: 90,
                                  height: 70,
                                  child: TextField(
                                    textAlign: TextAlign.center,
                                    autofocus: true,

                                    onSubmitted: (value) {
                                      if (value.isNotEmpty) {
                                        bool notReptitive = !(items.any(
                                          (year) =>
                                              year.year == int.parse(value) &&
                                              year.year != item.year,
                                        ));

                                        if (notReptitive && value.isNotEmpty) {
                                          int year = int.parse(value);
                                          try {
                                            db.updateStudent(
                                              table: 'years',
                                              where: 'id',
                                              value: item.id,
                                              student: {'year': year},
                                            );
                                            item.year = year;
                                            item.isEditing = false;
                                            setState(() {});
                                          } catch (e) {}
                                        } else {
                                          ScaffoldMessenger.of(context)
                                            ..removeCurrentSnackBar()
                                            ..showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'error_equal_values'.tr,
                                                ),
                                              ),
                                            );
                                        }
                                      }
                                    },
                                    controller: item.yearController,
                                    maxLength: 4,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                  ),
                                )
                              : Text(
                                  "${'education_year'.tr} (${item.yearController.text})",
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ],
                      ),
                    ),

                    Positioned(
                      left: 560,
                      top: 10,
                      child: PopupMenuButton<int>(
                        onSelected: (value) {
                          switch (value) {
                            case 1:
                              {
                                setState(() {
                                  db.deleteStudent(
                                    table: 'years',
                                    where: 'id',
                                    value: item.id,
                                  );
                                  items.removeAt(index);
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
                          PopupMenuItem(value: 1, child: Text('remove'.tr)),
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
    );
  }
}
