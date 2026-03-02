import 'package:flutter/material.dart';
import 'package:school/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:school/detailes/detailes_information/detailes_stu_image_picker.dart';
import '/detailes/detailes_controller_infor_stu.dart';
import 'package:school/widgets/coustom_container_button.dart';
import 'package:school/servers/data_base.dart';

class IntroductionPage extends StatefulWidget {
  const IntroductionPage({super.key});

  @override
  State<IntroductionPage> createState() {
    return _IntroductionPage();
  }
}

class _IntroductionPage extends State<IntroductionPage> {
  final List<DetailesControllerInforStu> items = [];
  final DBstudents db = DBstudents();
  final FocusNode _focusName = FocusNode();
  final FocusNode _focusBasenumber = FocusNode();
  bool _loading = true;
  List<int> baseNumbers = [];

  @override
  void initState() {
    super.initState();
    _loadIntroduction();
  }

  bool isValidBaseNumber(String value, DetailesControllerInforStu currentItem) {
    if (value.isEmpty) return false;
    int? newValue = int.tryParse(value);
    int? oldValueInt = int.tryParse(currentItem.oldBaseNumber!);

    if (newValue == oldValueInt) return true;

    bool alreadyExists = baseNumbers.contains(newValue);

    return !alreadyExists;
  }

  void updateIntroduction(DetailesControllerInforStu item) async {
    setState(() {
      db.updateStudent(
        table: 'introduction',
        where: 'id',
        value: item.id,
        student: {
          'firstName': item.firstName.text,
          'baseNumber': item.baseNumber.text,
        },
      );
      item.isEditing = false;
    });
  }

  void _loadIntroduction() async {
    final all = await db.getAllStudents(table: "introduction");

    items.clear();
    items.addAll(
      all
          .map((e) => DetailesControllerInforStu()..fromMap(e))
          .toList()
          .cast<DetailesControllerInforStu>(),
    );
    items.sort((a, b) => a.baseNumber.text.compareTo(b.baseNumber.text));
    baseNumbers = items.map((e) => int.tryParse(e.baseNumber.text)!).toList();
    if (!mounted) return;
    setState(() {
      _loading = false;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _focusName.dispose();
    _focusBasenumber.dispose();
    for (var item in items) {
      item.dispose();
    }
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
              colors: Theme.of(context).brightness == Brightness.dark
                  ? [
                      AppTheme.getPrimary(context),
                      AppTheme.getSecondary(context),
                      AppTheme.getAccent(context),
                      AppTheme.getInfo(context),
                    ]
                  : [
                      const Color(0xFFFFC371),
                      const Color(0xFFFF8A80),
                      const Color(0xFF8EC5FF),
                      const Color(0xFFA18AFF),
                    ],
              stops: const [0.0, 0.35, 0.70, 1.0],
            ),
            color: Colors.white.withValues(alpha: 0.18),
          ),
        ),
        shape: const Border(
          bottom: BorderSide(color: Colors.black, width: 0.3),
        ),
        title: Center(
          child: Text(
            'individuals'.tr,
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _loading = true;
                _loadIntroduction();
              });
            },
            icon: const Icon(Icons.refresh, size: 30),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        tooltip: 'floating_add_individuals'.tr,
        onPressed: () async {
          int baseNumber = 1;
          while (baseNumbers.any((e) => e == baseNumber)) {
            baseNumber++;
          }
          final id = await db.insertStudent(
            table: 'introduction',
            student: DetailesControllerInforStu(
              baseNumber: TextEditingController(text: baseNumber.toString()),
            ).toMap(),
          );
          items.add(
            DetailesControllerInforStu(
              id: id,
              baseNumber: TextEditingController(text: baseNumber.toString()),
            ),
          );
          baseNumbers = items
              .map((e) => int.tryParse(e.baseNumber.text)!)
              .toList();
          setState(() {});
        },

        child: Icon(Icons.add, size: 50),
      ),
      body: Center(
        child: ListView.builder(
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
                            Get.to(TablePage(item: item));
                          }
                        },
                        width: 600,
                        height: 100,

                        decoration: decoration,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(FontAwesomeIcons.user, size: 60),
                            SizedBox(width: 20),
                            if (item.isEditing) ...[
                              SizedBox(
                                width: 400,
                                height: 50,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        autofocus: true,
                                        focusNode: _focusName,
                                        controller: item.firstName,
                                        maxLength: 15,
                                        decoration: InputDecoration(
                                          hintText: 'first_name'.tr,
                                        ),
                                        onSubmitted: (value) {
                                          setState(() {
                                            updateIntroduction(item);
                                            item.isEditing = false;
                                          });
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 20),
                                    Expanded(
                                      child: TextField(
                                        autofocus: true,
                                        focusNode: _focusBasenumber,
                                        maxLength: 10,
                                        controller: item.baseNumber,
                                        decoration: InputDecoration(
                                          hintText: 'base_number'.tr,
                                        ),

                                        onSubmitted: (value) {
                                          if ((isValidBaseNumber(
                                            value,
                                            item,
                                          ))) {
                                            setState(() {
                                              updateIntroduction(item);
                                              item.isEditing = false;
                                            });
                                          } else {
                                            ScaffoldMessenger.of(context)
                                              ..removeCurrentSnackBar()
                                              ..showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'error_equal_base_number'
                                                        .tr,
                                                  ),
                                                ),
                                              );
                                          }
                                        },
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ] else ...[
                              SizedBox(
                                child: Text(
                                  "(${item.firstName.text})",
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(width: 20),
                              SizedBox(
                                child: Text(
                                  "[${item.baseNumber.text}]",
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
                                      table: 'introduction',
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
                                    item.oldBaseNumber = item.baseNumber.text;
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
      ),
    );
  }
}

class TablePage extends StatefulWidget {
  final DetailesControllerInforStu item;
  const TablePage({super.key, required this.item});

  @override
  State<TablePage> createState() => _TablePageState();
}

class _TablePageState extends State<TablePage> {
  final DBstudents db = DBstudents();

  @override
  Widget build(BuildContext context) {
    final backgroundColor = AppTheme.getBackground(context);
    final primaryGradient = Theme.of(context).brightness == Brightness.dark
        ? AppTheme.darkPrimaryGradient
        : AppTheme.lightPrimaryGradient;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        toolbarHeight: 80,
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: primaryGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.getPrimary(context).withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
        ),
        title: Text(
          'student_profile'.tr,
          style: AppTheme.getHeadingStyle(
            context,
          ).copyWith(color: Colors.white, fontSize: 28),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              tooltip: 'save'.tr,
              icon: const Icon(Icons.save_rounded, color: Colors.white),
              onPressed: _saveData,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildSectionTitle(context, 'image'.tr),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,

              physics: const BouncingScrollPhysics(),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildImageCard('person'.tr, widget.item.image1, (img) {
                    setState(() => widget.item.image1 = img);
                  }),
                  const SizedBox(width: 100),
                  _buildImageCard('identity_card'.tr, widget.item.image2, (
                    img,
                  ) {
                    setState(() => widget.item.image2 = img);
                  }, isCard: true),
                  const SizedBox(width: 100),
                  _buildImageCard('document'.tr, widget.item.image3, (img) {
                    setState(() => widget.item.image3 = img);
                  }),
                ],
              ),
            ),

            const SizedBox(height: 32),

            _buildSectionTitle(context, 'personal_information'.tr),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: AppTheme.getPremiumCardDecoration(context),
              child: Column(
                children: [
                  _buildDualTextFieldRow(
                    context,
                    label1: 'first_name'.tr,
                    ctrl1: widget.item.firstName,
                    label2: 'last_name'.tr,
                    ctrl2: widget.item.lastName,
                  ),
                  const SizedBox(height: 20),
                  _buildDualTextFieldRow(
                    context,
                    label1: 'base_number'.tr,
                    ctrl1: widget.item.baseNumber,
                    isId: true,
                    label2: 'gender'.tr,
                    ctrl2: widget.item.gender,
                  ),
                  const SizedBox(height: 20),
                  _buildDualTextFieldRow(
                    context,
                    label1: 'age'.tr,
                    ctrl1: widget.item.age,
                    label2: 'phone'.tr,
                    ctrl2: widget.item.studentPhone,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            _buildSectionTitle(context, 'family_information'.tr),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: AppTheme.getPremiumCardDecoration(context),
              child: Column(
                children: [
                  _buildDualTextFieldRow(
                    context,
                    label1: 'father_name'.tr,
                    ctrl1: widget.item.fatherName,
                    label2: 'grandfather'.tr,
                    ctrl2: widget.item.grandFather,
                  ),
                  const SizedBox(height: 20),
                  _buildDualTextFieldRow(
                    context,
                    label1: 'uncle_name'.tr,
                    ctrl1: widget.item.uncleName,
                    label2: 'cousin_name'.tr,
                    ctrl2: widget.item.cousinName,
                  ),
                  const SizedBox(height: 20),
                  _buildDualTextFieldRow(
                    context,
                    label1: 'relative_phone'.tr,
                    ctrl1: widget.item.relativePhone,
                    label2: 'address'.tr,
                    ctrl2: widget.item.address,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            _buildSectionTitle(context, 'additional_notes'.tr),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: AppTheme.getPremiumCardDecoration(context),
              child: PremiumTextField(
                controller: widget.item.note,
                label: 'write_note'.tr,
                maxLines: 4,
                maxLength: 120,
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Future<void> _saveData() async {
    final db = DBstudents();
    await db.updateStudent(
      table: 'introduction',
      where: 'id',
      value: widget.item.id,
      student: widget.item.toMap(),
    );
    if (mounted) {
      ScaffoldMessenger.of(context)
        ..removeCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              "${'student'.tr} ${widget.item.id} ${'updated_successfully'.tr}",
            ),
            backgroundColor: AppTheme.getSuccess(context),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
    }
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        title,
        style: AppTheme.getSubheadingStyle(
          context,
        ).copyWith(fontSize: 20, color: AppTheme.getPrimary(context)),
      ),
    );
  }

  Widget _buildDualTextFieldRow(
    BuildContext context, {
    required String label1,
    required TextEditingController ctrl1,
    required String label2,
    required TextEditingController ctrl2,
    bool? isId,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return Column(
            children: [
              PremiumTextField(controller: ctrl1, label: label1, isId: isId),
              const SizedBox(height: 16),
              PremiumTextField(controller: ctrl2, label: label2),
            ],
          );
        } else {
          return Row(
            children: [
              Expanded(
                child: PremiumTextField(
                  controller: ctrl1,
                  label: label1,
                  isId: isId,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: PremiumTextField(controller: ctrl2, label: label2),
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildImageCard(
    String title,
    dynamic image,
    Function(dynamic) onPick, {
    bool? isCard,
  }) {
    return Container(
      width: isCard ?? false ? 400 : 300,
      height: isCard ?? false ? 300 : 400,
      decoration: AppTheme.getPremiumCardDecoration(context),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: DetailesStuImagePicker(
                title: "",
                tooltip: title,
                maxWidthContainer: isCard ?? false ? 380 : 280,
                maxHeightContainer: 280,
                onImagePicked: onPick,
                image: image,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              title,
              style: AppTheme.getCaptionStyle(
                context,
              ).copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class PremiumTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final int maxLines;
  final int? maxLength;
  final bool? isId;

  const PremiumTextField({
    super.key,
    required this.controller,
    required this.label,
    this.maxLines = 1,
    this.maxLength,
    this.isId,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: !(isId ?? false),
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      style: AppTheme.getBodyStyle(
        context,
      ).copyWith(color: AppTheme.getTextPrimary(context)),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: AppTheme.getTextSecondary(context)),
        filled: true,
        fillColor: AppTheme.getSurface(context).withValues(alpha: 0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppTheme.getBorder(context)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppTheme.getBorder(context).withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppTheme.getPrimary(context), width: 2),
        ),
      ),
    );
  }
}
