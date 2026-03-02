import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:school/detailes/detailes_information/detailes_table_threeYearsScores.dart';
import 'package:school/detailes/detailes_information/print.dart';
import 'package:school/servers/data_base.dart';
import 'package:school/theme/app_theme.dart';
import '/detailes/detailes_controller_infor_stu.dart';
import '../detailes/detailes_information/detailes_stu_image_picker.dart';
import '../detailes/detailes_information/detailes_stu_tab_introduction.dart';
import 'package:school/detailes/detailes_information/detailes_stu_table_notice.dart';
import '../detailes/detailes_information/information_database.dart';

class InformationStudentsPage extends StatefulWidget {
  final DetailesControllerStudents students;
  const InformationStudentsPage({super.key, required this.students});

  @override
  State<InformationStudentsPage> createState() =>
      _InformationStudentsPageState();
}

class _InformationStudentsPageState extends State<InformationStudentsPage> {
  final db = DBstudents();
  bool _loading = true;
  Map<String, dynamic> score10 = {};
  Map<String, dynamic> score11 = {};
  Map<String, dynamic> score12 = {};
  late DetailesInformationDataBase informationDataBase;
  late DetailesControllerInforStu introduction;
  late DetailesControllerNotice notice;

  @override
  void initState() {
    super.initState();
    introduction = DetailesControllerInforStu();
    notice = DetailesControllerNotice(
      year: widget.students.year,
      className: widget.students.className,
      id: widget.students.id!,
      firstName: widget.students.firstName,
      baseNumber: widget.students.baseNumber,
    );
    informationDataBase = DetailesInformationDataBase(
      students: widget.students,
      introduction: introduction,
      notice: notice,
    );
    _loadStudents();
  }

  void _loadStudents() async {
    await informationDataBase.loadIntroduction();
    await informationDataBase.loadNotice();
    if (!mounted) return;
    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 20),
              Text(
                "Loading Student Data...",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(appBar: _buildModernAppBar(), body: _buildFixedBody());
  }

  Widget _buildFixedBody() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 1000, maxWidth: 1200),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildStudentImagesSection(),
              const SizedBox(height: 30),
              _buildIntroductionSection(),
              const SizedBox(height: 40),
              _buildScoresSection(),
              const SizedBox(height: 40),
              _buildThreeYearsSection(),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildModernAppBar() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return PreferredSize(
      preferredSize: const Size.fromHeight(90),
      child: Builder(
        builder: (context) => AppBar(
          elevation: 0,
          toolbarHeight: 90,
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            decoration: isDark
                ? AppTheme.getPremiumPrimaryDecoration(context)
                : BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.blue.shade700, Colors.blue.shade500],
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'title_student_management'.tr,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "${widget.students.firstName} • ${'class'.tr} ${widget.students.className} • ${widget.students.year}",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                      ),
                      child: IconButton(
                        tooltip: 'save'.tr,
                        onPressed: () async {
                          await informationDataBase.databaseUPorIN();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Row(
                                children: [
                                  Icon(Icons.check_circle, color: Colors.white),
                                  SizedBox(width: 10),
                                  Text('save_successfully'.tr),
                                ],
                              ),
                              backgroundColor: Colors.green.shade600,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.save_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStudentImagesSection() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: AppTheme.getPremiumCardDecoration(context),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1565C0).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.person_pin,
                  color: Color(0xFF1565C0),
                  size: 24,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'student_identification'.tr,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF37474F),
                      ),
                    ),
                    Text(
                      'image'.tr,
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () =>
                    ProfilePrintHelper.generateAndPrint(introduction),
                icon: const Icon(Icons.print, size: 18),
                label: Text('print'.tr),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildImageCard(introduction.image1, 'person'.tr, 280, 350),
                const SizedBox(width: 25),
                _buildImageCard(
                  introduction.image2,
                  'identity_card'.tr,
                  400,
                  280,
                ),
                const SizedBox(width: 25),
                _buildImageCard(introduction.image3, 'document'.tr, 280, 350),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageCard(
    String? image,
    String title,
    double width,
    double height,
  ) {
    return SizedBox(
      width: width,
      height: height,
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              DetailesStuImagePicker(
                image: image,
                title: title,
                maxWidthContainer: width,
                maxHeightContainer: height,
              ),
              Container(color: Colors.transparent),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIntroductionSection() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: AppTheme.getPremiumCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.info, color: Colors.green, size: 24),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'personal_information'.tr,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'family_information'.tr,
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          DetailesStuTabIntroduction2(introduction: introduction),
        ],
      ),
    );
  }

  Widget _buildScoresSection() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: AppTheme.getPremiumCardDecoration(context),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.assignment,
                  color: Colors.orange,
                  size: 24,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'academic_records'.tr,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.getTextPrimary(context),
                      ),
                    ),
                    Text(
                      'subtitle_notice'.tr,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.getTextSecondary(context),
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () =>
                    PrintNoticeHelper.generateAndPrint(notice, context),
                icon: const Icon(Icons.print, size: 18),
                label: Text('print'.tr),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Tablenotice(
            scores: notice,
            introduction: introduction,
            students: widget.students,
          ),
        ],
      ),
    );
  }

  Widget _buildThreeYearsSection() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: AppTheme.getPremiumCardDecoration(context),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.purple.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.history_edu,
                  color: Colors.purple,
                  size: 24,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'three_years'.tr,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'subtitle_three_years'.tr,
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => ThreeYearsScoresPrintHelper.generateAndPrint(
                  student: widget.students,
                  inforStu: introduction,
                  tenClass: score10,
                  elevenClass: score11,
                  twelveClass: score12,
                ),
                icon: const Icon(Icons.print, size: 18),
                label: Text('print'.tr),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          TableYearsScoreses(
            students: widget.students,
            valuesOfThreeYears: ({tenClass, elevenClass, twelveClass}) {
              score10 = tenClass!;
              score11 = elevenClass!;
              score12 = twelveClass!;
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    introduction.dispose();
    notice.dispose();
    super.dispose();
  }
}
