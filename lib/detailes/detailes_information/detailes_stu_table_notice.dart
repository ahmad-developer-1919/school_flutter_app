import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:school/detailes/detailes_class/detailes_class.dart';
import 'package:school/detailes/detailes_information/detailes_function.dart';
import 'package:school/theme/app_theme.dart';
import '/detailes/detailes_controller_infor_stu.dart';

class Tablenotice extends StatelessWidget {
  final DetailesControllerNotice scores;
  final DetailesControllerInforStu introduction;
  final DetailesControllerStudents students;

  const Tablenotice({
    super.key,
    required this.scores,
    required this.introduction,
    required this.students,
  });

  Calculate get calculate => Calculate(scores: scores);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedBuilder(
      animation: Listenable.merge(scores.listenables),
      builder: (context, _) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: isDark
              ? AppTheme.getPremiumPrimaryDecoration(context)
              : BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
          child: Column(
            children: [
              // Modern Header
              _buildModernHeader(context),
              const SizedBox(height: 25),

              // Academic Records Table
              _buildAcademicRecordsTable(context),
              const SizedBox(height: 25),

              // Office Note and Footer Row
              Row(
                children: [
                  Expanded(child: _buildOfficeNote(context)),
                  const SizedBox(width: 25),
                  Expanded(child: _buildFooter(context)),
                ],
              ),
              const SizedBox(height: 25),

              // Attendance Records
              _buildAttendanceRecords(context),
            ],
          ),
        );
      },
    );
  }

  Widget _buildModernHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: isDark
          ? AppTheme.getPremiumCardDecoration(context)
          : BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blue.shade600,
                  Colors.blue.shade400,
                  Colors.indigo.shade400,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withValues(alpha: 0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
      child: Column(
        children: [
          Text(
            'academic_records'.tr,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _buildInfoCard(
                  'student_name'.tr,
                  "${introduction.firstName.text} ",
                  Icons.person,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildInfoCard(
                  'father_name'.tr,
                  introduction.fatherName.text,
                  Icons.family_restroom,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildInfoCard(
                  'class'.tr,
                  "${classes[students.className]}",
                  Icons.school,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildInfoCard(
                  'year'.tr,
                  "${students.year}",
                  Icons.calendar_today,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildAcademicRecordsTable(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: isDark
          ? AppTheme.getPremiumCardDecoration(context)
          : BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? AppTheme.darkPrimaryGradient
                    : [Colors.blue.shade700, Colors.blue.shade500],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'subjects'.tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'first_semester'.tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'second_semester'.tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'total'.tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

          // Subject Rows
          ..._buildSubjectRows(context),

          // Summary Rows
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? AppTheme.darkCardGradient
                    : [Colors.blue.shade50, Colors.indigo.shade50],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Column(
              children: [
                _buildSummaryRow(
                  'first_semester_total'.tr,
                  "${calculate.firstTotal()}",
                ),
                _buildSummaryRow(
                  'second_semester_total'.tr,
                  "${calculate.secondTotal()}",
                ),
                _buildSummaryRow('grand_total'.tr, "${calculate.fandsTotal()}"),
                const Divider(height: 20, color: Colors.grey),
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryRow(
                        'first_percentage'.tr,
                        "${calculate.fPercentage()}%",
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildSummaryRow(
                        'overall_percentage'.tr,
                        "${calculate.fandsPercentage()}%",
                      ),
                    ),
                  ],
                ),
                const Divider(height: 20, color: Colors.grey),
                Row(
                  children: [
                    Expanded(
                      child: _buildResultCard(
                        'first_result'.tr,
                        calculate.calculationFResult(),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildResultCard(
                        'overall_result'.tr,
                        calculate.calculationSResult(),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Expanded(
                      child: _buildResultCard(
                        'first_degree'.tr,
                        calculate.calculationFDegree(),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildResultCard(
                        'overall_degree'.tr,
                        calculate.calculationfandSDegree(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSubjectRows(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subjects = [
      ('quran'.tr, scores.fquran, scores.squran),
      ('religion'.tr, scores.freligiousEducation, scores.sreligiousEducation),
      ('dari'.tr, scores.fdari, scores.sdari),
      ('math'.tr, scores.fmathematic, scores.smathematic),
      ('science'.tr, scores.fscience, scores.sscience),
      ('chemistry'.tr, scores.fchemistry, scores.schemistry),
      ('biology'.tr, scores.fbiology, scores.sbiology),
      ('physics'.tr, scores.fphysics, scores.sphysics),
      ('english_subject'.tr, scores.fenglish, scores.senglish),
      ('pashto'.tr, scores.fpashto, scores.spashto),
      ('history'.tr, scores.fhistory, scores.shistory),
      ('computer'.tr, scores.fcomputer, scores.scomputer),
      ('geography'.tr, scores.fgeography, scores.sgeography),
      ('arabic'.tr, scores.farabic, scores.sarabic),
      ('geology'.tr, scores.fgeology, scores.sgeology),
      ('life_skills'.tr, scores.flifeSkills, scores.slifeSkills),
      ('art'.tr, scores.fart, scores.sart),
      ('calligraphy'.tr, scores.fgoodHandwriting, scores.sgoodHandwriting),
      ('sport'.tr, scores.fsports, scores.ssports),
      ('ethics'.tr, scores.fethics, scores.sethics),
    ];

    return subjects.map((subject) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey.shade300, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                subject.$1,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isDark
                      ? AppTheme.getTextSecondary(context)
                      : Colors.grey.shade800,
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: _buildScoreField(subject.$2, true, context),
            ),
            Expanded(
              flex: 1,
              child: _buildScoreField(subject.$3, false, context),
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  "${calculate.calculateOFtotal(subject.$2.text, subject.$3.text)}",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade700,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildScoreField(
    TextEditingController controller,
    bool isFirst,
    BuildContext context,
  ) {
    return Container(
      height: 35,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        maxLength: 2,
        textInputAction: TextInputAction.next,
        onSubmitted: (value) {
          FocusScope.of(context).nextFocus();
        },
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            vertical: 5,
            horizontal: 10,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.red.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.blue, width: 2),
          ),
          filled: true,
          fillColor: isFirst ? Colors.blue.shade50 : Colors.green.shade50,
          counterText: "",
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            value.contains('a'.tr) || value.contains('successful'.tr)
                ? Colors.green.shade100
                : value.contains('b'.tr) || value.contains('more_effort'.tr)
                ? Colors.blue.shade100
                : Colors.orange.shade100,
            value.contains('a'.tr) || value.contains('successful'.tr)
                ? Colors.green.shade200
                : value.contains('b'.tr) || value.contains('more_effort'.tr)
                ? Colors.blue.shade200
                : Colors.orange.shade200,
          ],
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: value.contains('a'.tr) || value.contains('successful'.tr)
              ? Colors.green.shade300
              : value.contains('b'.tr) || value.contains('more_effort'.tr)
              ? Colors.blue.shade300
              : Colors.orange.shade300,
        ),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: value.contains('a'.tr) || value.contains('successful'.tr)
                  ? Colors.green.shade800
                  : value.contains('a'.tr) || value.contains('more_effort'.tr)
                  ? Colors.blue.shade800
                  : Colors.orange.shade800,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildOfficeNote(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 200,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? AppTheme.darkCardGradient
              : [Colors.orange.shade50, Colors.amber.shade50],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.note_alt, color: Colors.orange.shade700, size: 20),
              const SizedBox(width: 8),
              Text(
                'office_note'.tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: TextField(
              controller: scores.officeNote,
              maxLines: null,
              expands: true,
              decoration: InputDecoration(
                hintText: 'enter_office_notes_here'.tr,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.orange.shade300),
                ),
                contentPadding: const EdgeInsets.all(12),
                filled: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 200,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? AppTheme.darkCardGradient
              : [Colors.purple.shade50, Colors.indigo.shade50],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purple.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_stories, color: Colors.purple.shade700, size: 30),
          const SizedBox(height: 10),
          Text(
            'advice'.tr,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontStyle: FontStyle.italic,
              color: isDark ? AppTheme.darkTextSecondary : Color(0xFF5D4037),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceRecords(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? AppTheme.darkCardGradient
              : [Colors.green.shade50, Colors.teal.shade50],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.how_to_reg, color: Colors.green.shade700, size: 20),
              const SizedBox(width: 8),
              Text(
                'attendance_records'.tr,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildAttendanceColumn(
                  'present'.tr,
                  scores.firstHalfPresent,
                  scores.secondHalfPresent,
                  scores.tpresent,
                  context,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildAttendanceColumn(
                  'absent'.tr,
                  scores.firstHalfAbsent,
                  scores.secondHalfAbsent,
                  scores.tabsent,
                  context,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildAttendanceColumn(
                  'patient'.tr,
                  scores.firstHalfPatient,
                  scores.secondHalfPatient,
                  scores.tpatient,
                  context,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildAttendanceColumn(
                  'permission'.tr,
                  scores.firstHalfPermission,
                  scores.secondHalfPermission,
                  scores.tpermission,
                  context,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceColumn(
    String label,
    TextEditingController firstHalf,
    TextEditingController secondHalf,
    int? total,
    BuildContext context,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: BoxDecoration(
        color: AppTheme.getCard(context),
        borderRadius: BorderRadius.circular(10),
        border: BoxBorder.all(color: AppTheme.getBorder(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withValues(alpha: 0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.green.shade700,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: firstHalf,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  maxLength: 3,
                  decoration: InputDecoration(
                    fillColor: isDark
                        ? const Color.fromARGB(255, 32, 70, 75)
                        : null,
                    labelText: 'first'.tr,
                    labelStyle: TextStyle(fontSize: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 5,
                    ),
                    counterText: "",
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: TextField(
                  controller: secondHalf,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  maxLength: 3,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    fillColor: isDark
                        ? const Color.fromARGB(255, 32, 70, 75)
                        : null,
                    labelText: 'second'.tr,
                    labelStyle: TextStyle(fontSize: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(color: Colors.green.shade300),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 5,
                    ),
                    counterText: "",
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              "${calculate.calculateOFtotal(firstHalf.text, secondHalf.text)}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade800,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
