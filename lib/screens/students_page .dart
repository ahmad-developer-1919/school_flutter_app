import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:school/detailes/detailes_class/detailes_Class.dart';
import 'package:school/detailes/detailes_controller_infor_stu.dart';
import 'package:school/theme/app_theme.dart';
import 'package:school/widgets/custom_search_text.dart';
import 'package:school/widgets/providers.dart';
import 'package:sticky_headers/sticky_headers.dart';
import '/servers/data_base.dart';
import '/widgets/coustom_container_button.dart';
import 'scores_students_page.dart';

class StudentsPage extends StatefulWidget {
  const StudentsPage({super.key});

  @override
  State<StudentsPage> createState() {
    return _StudentsPageState();
  }
}

class _StudentsPageState extends State<StudentsPage> {
  final db = DBstudents();
  List<DetailesControllerStudents> items = [];

  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

  void _loadStudents() async {
    if (!mounted) return;
    context.read<StudentProvider>().refreshAfterAdd();
  }

  @override
  Widget build(BuildContext context) {
    final studentProvider = context.watch<StudentProvider>();
    if (studentProvider.isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: ListView.builder(
        itemCount: studentProvider.items.length,
        itemBuilder: (context, index) {
          items = studentProvider.items;
          bool isFirstOfYear =
              index == 0 ||
              studentProvider.items[index].year !=
                  studentProvider.items[index - 1].year;
          bool isFirstOfClass =
              index == 0 ||
              items[index].className != items[index - 1].className;

          if (isFirstOfYear || isFirstOfClass) {
            return StickyHeader(
              header: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 30),

                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.4),
                  gradient: LinearGradient(colors: AppTheme.lightCardGradient),
                ),

                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minWidth: constraints.maxWidth,
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 60,
                              ),
                              child: Text(
                                "${'title_student'.tr} - {${'year'.tr}: ${items[index].year}}{${'class'.tr}: ${classes[items[index].className]}}",
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Positioned(
                              right: 10,
                              child: IconButton(
                                onPressed: () {
                                  context
                                      .read<StudentProvider>()
                                      .refreshAfterAdd();
                                },
                                icon: const Icon(Icons.refresh),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              content: Column(
                children: buildCardFormClassAndYear(
                  studentProvider,
                  items[index].year,
                  items[index].className,
                  index,
                ),
              ),
            );
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }

  List<Widget> buildCardFormClassAndYear(
    StudentProvider studentProvider,
    int currentYear,
    int currentClass,
    int index,
  ) {
    return items
        .where(
          (item) => item.year == currentYear && item.className == currentClass,
        )
        .map((item) {
          return buildStudentsCard(item, index, studentProvider);
        })
        .toList();
  }

  Widget buildStudentsCard(
    DetailesControllerStudents item,
    int index,
    StudentProvider studentProvider,
  ) {
    return Center(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: EdgeInsets.only(bottom: 30),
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
                decoration: AppTheme.getPremiumCardDecoration(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.school, color: Colors.black, size: 60),
                    SizedBox(width: 20),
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
                                  dataList: studentProvider.firstName!,
                                  onItemSelected: (value) {
                                    setState(() {
                                      item.firstName = value;
                                      db.updateStudent(
                                        table: 'students',
                                        where: 'id',
                                        value: item.id,
                                        student: item.toMap(),
                                      );
                                      if (item.baseNumber.isNotEmpty) {
                                        item.isEditing = false;
                                      } else {
                                        ScaffoldMessenger.of(context)
                                          ..removeCurrentSnackBar()
                                          ..showSnackBar(
                                            SnackBar(
                                              content: Text('error_student'.tr),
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
                                  dataList: studentProvider.baseNumber!,
                                  onItemSelected: (value) {
                                    setState(() {
                                      item.baseNumber = value;
                                      db.updateStudent(
                                        table: 'students',
                                        where: 'id',
                                        value: item.id,
                                        student: item.toMap(),
                                      );
                                      if (item.firstName.isNotEmpty) {
                                        item.isEditing = false;
                                      } else {
                                        ScaffoldMessenger.of(context)
                                          ..removeCurrentSnackBar()
                                          ..showSnackBar(
                                            SnackBar(
                                              content: Text('error_student'.tr),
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
  }
}
