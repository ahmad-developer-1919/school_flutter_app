import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:school/detailes/detailes_class/detailes_class.dart';
import 'package:school/theme/app_theme.dart';
import 'package:school/widgets/providers.dart';
import 'package:sticky_headers/sticky_headers.dart';
import 'student_page.dart';
import '../servers/data_base.dart';
import '../widgets/coustom_container_button.dart';

class ClassesPage extends StatefulWidget {
  const ClassesPage({super.key});

  @override
  State<ClassesPage> createState() {
    return _ClassesPageState();
  }
}

class _ClassesPageState extends State<ClassesPage> {
  final db = DBstudents();
  List<ClassesItem> items = [];

  @override
  void initState() {
    super.initState();
    context.read<ClassProvider>().refreshAfterAdd();
  }

  @override
  Widget build(BuildContext context) {
    final classProvider = context.watch<ClassProvider>();
    if (classProvider.isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: ListView.builder(
        itemCount: classProvider.items.length,
        itemBuilder: (context, index) {
          items = classProvider.items;
          bool isFirstOfYear =
              index == 0 || items[index].year != items[index - 1].year;

          if (isFirstOfYear) {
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
                                "${'title_class'.tr} - {${'year'.tr}: ${items[index].year}}",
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
                                      .read<ClassProvider>()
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
                children: _buildClassesForThisYear(items[index].year, index),
              ),
            );
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }

  List<Widget> _buildClassesForThisYear(int selectedYear, int index) {
    return items.where((item) => item.year == selectedYear).map((item) {
      return buildClasses(item, index, context);
    }).toList();
  }

  Widget buildClasses(ClassesItem item, int index, BuildContext context) {
    final decoration = AppTheme.getPremiumCardDecoration(context);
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
                    Get.to(StudentPage(cItem: item));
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
                                        content: Text('error_equal_values'.tr),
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
                      padding: const EdgeInsets.only(left: 94, bottom: 60),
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
            ],
          ),
        ),
      ),
    );
  }
}
