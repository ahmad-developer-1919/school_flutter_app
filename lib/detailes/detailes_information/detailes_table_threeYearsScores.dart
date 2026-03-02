import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:school/detailes/detailes_controller_infor_stu.dart';
import 'package:school/servers/data_base.dart';
import 'package:school/theme/app_theme.dart';

class TableYearsScoreses extends StatefulWidget {
  final DetailesControllerStudents students;
  final Function({
    Map<String, dynamic>? tenClass,
    Map<String, dynamic>? elevenClass,
    Map<String, dynamic>? twelveClass,
  })
  valuesOfThreeYears;

  const TableYearsScoreses({
    super.key,
    required this.students,
    required this.valuesOfThreeYears,
  });

  @override
  State<TableYearsScoreses> createState() => _TableYearsScoresesState();
}

class _TableYearsScoresesState extends State<TableYearsScoreses> {
  Map<String, dynamic>? tenClass;
  Map<String, dynamic>? elevenClass;
  Map<String, dynamic>? twelveClass;

  final Map<String, dynamic> empty = {
    "tquran": 0,
    "treligion": 0,
    "tdari": 0,
    "tmath": 0,
    "tchemistry": 0,
    "tbiology": 0,
    "tphysics": 0,
    "thistory": 0,
    "tgeography": 0,
    "tscience": 0,
    "tenglish": 0,
    "tcomputer": 0,
    "tpashto": 0,
    "tsport": 0,
    "tethics": 0,
    "tgeology": 0,
    "total": 0,
    "year": 0,
  };

  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadScores();
  }

  Future<void> _loadScores() async {
    final db = DBstudents();
    final allScores = await db.getAllStudents(table: 'notice');

    final tenClass = allScores.firstWhere(
      (r) =>
          (r['className']) == 10 &&
          (r['firstName']) == widget.students.firstName &&
          (r['baseNumber']) == widget.students.baseNumber,
      orElse: () => empty,
    );
    final elevenClass = allScores.firstWhere(
      (r) =>
          (r['className']) == 11 &&
          (r['firstName']) == widget.students.firstName &&
          (r['baseNumber']) == widget.students.baseNumber,
      orElse: () => empty,
    );
    final twelveClass = allScores.firstWhere(
      (r) =>
          (r['className']) == 12 &&
          (r['firstName']) == widget.students.firstName &&
          (r['baseNumber']) == widget.students.baseNumber,
      orElse: () => empty,
    );

    if (!mounted) return;

    setState(() {
      this.tenClass = tenClass;
      this.elevenClass = elevenClass;
      this.twelveClass = twelveClass;
      _loading = false;
    });

    widget.valuesOfThreeYears(
      tenClass: this.tenClass,
      elevenClass: this.elevenClass,
      twelveClass: this.twelveClass,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (_loading) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? const Color.fromARGB(116, 58, 114, 112)
            : Colors.white70,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A8A).withValues(alpha: 0.02),
                border: const Border(
                  bottom: BorderSide(color: Color(0xFFF1F5F9)),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.analytics_outlined, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    'performance_comparison'.tr,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,

                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  _buildHeaderRow(),
                  const SizedBox(height: 8),
                  _buildScoreRow('academic_year'.tr, "year", isHeaderRow: true),
                  _buildScoreRow('quran'.tr, "tquran"),
                  _buildScoreRow('religion'.tr, "treligion"),
                  _buildScoreRow('dari'.tr, "tdari"),
                  _buildScoreRow('math'.tr, "tmath"),
                  _buildScoreRow('chemistry'.tr, "tchemistry"),
                  _buildScoreRow('biology'.tr, "tbiology"),
                  _buildScoreRow('physics'.tr, "tphysics"),
                  _buildScoreRow('english_subject'.tr, "tenglish"),
                  _buildScoreRow('pashto'.tr, "tpashto"),
                  _buildScoreRow('history'.tr, "thistory"),
                  _buildScoreRow('computer'.tr, "tcomputer"),
                  _buildScoreRow('geography'.tr, "tgeography"),
                  _buildScoreRow('geology'.tr, "tgeology"),
                  _buildScoreRow('sport'.tr, "tsport"),
                  _buildScoreRow('ethics'.tr, "tethics"),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFE2E8F0),
                    ),
                  ),
                  _buildScoreRow('total_score'.tr, "total", isTotalRow: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderRow() {
    final isDrak = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: isDrak
          ? AppTheme.getPremiumPrimaryDecoration(context)
          : BoxDecoration(
              color: const Color(0xFF1E3A8A),
              borderRadius: BorderRadius.circular(8),
            ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              'subjects'.tr,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '10th_grade'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '11th_grade'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '12th_grade'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreRow(
    String label,
    String key, {
    bool isHeaderRow = false,
    bool isTotalRow = false,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: isDark
          ? AppTheme.getPremiumCardDecoration(context)
          : isTotalRow
          ? BoxDecoration(
              color: const Color(0xFFF0F7FF),
              borderRadius: BorderRadius.circular(8),

              border: Border.all(color: const Color(0xFFBFDBFE)),
            )
          : AppTheme.getPremiumCardDecoration(context),
      child: Row(
        children: [
          _cell(label, flex: 3, bold: isTotalRow, align: TextAlign.left),
          _cell("${tenClass?[key] ?? 0}", flex: 2, bold: isTotalRow),
          _cell("${elevenClass?[key] ?? 0}", flex: 2, bold: isTotalRow),
          _cell("${twelveClass?[key] ?? 0}", flex: 2, bold: isTotalRow),
        ],
      ),
    );
  }

  Widget _cell(
    String text, {
    required int flex,
    bool bold = false,
    TextAlign align = TextAlign.center,
  }) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        textAlign: align,
        style: TextStyle(
          fontSize: 13,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
          color: AppTheme.getTextSecondary(context),
        ),
      ),
    );
  }
}
