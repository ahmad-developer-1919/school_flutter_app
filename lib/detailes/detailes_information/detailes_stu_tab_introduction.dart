import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:school/theme/app_theme.dart';
import '/detailes/detailes_controller_infor_stu.dart';

class DetailesStuTabIntroduction2 extends StatelessWidget {
  final DetailesControllerInforStu introduction;
  const DetailesStuTabIntroduction2({super.key, required this.introduction});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 1280,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildInfoGroup(context, 'personal_information'.tr, [
                  _buildRowInfo(
                    context,
                    'first_name'.tr,
                    introduction.firstName.text,
                  ),
                  _buildRowInfo(
                    context,
                    'last_name'.tr,
                    introduction.lastName.text,
                  ),
                  _buildRowInfo(
                    context,
                    'base_number'.tr,
                    introduction.baseNumber.text,
                  ),
                  _buildRowInfo(context, 'gender'.tr, introduction.gender.text),
                  _buildRowInfo(context, 'age'.tr, introduction.age.text),
                  _buildRowInfo(
                    context,
                    'phone'.tr,
                    introduction.studentPhone.text,
                  ),
                ]),
              ),
              const SizedBox(width: 30),
              Expanded(
                child: _buildInfoGroup(context, 'family_information'.tr, [
                  _buildRowInfo(
                    context,
                    'father_name'.tr,
                    introduction.fatherName.text,
                  ),
                  _buildRowInfo(
                    context,
                    'grandfather'.tr,
                    introduction.grandFather.text,
                  ),
                  _buildRowInfo(
                    context,
                    'uncle_name'.tr,
                    introduction.uncleName.text,
                  ),
                  _buildRowInfo(
                    context,
                    'cousin_name'.tr,
                    introduction.cousinName.text,
                  ),
                  _buildRowInfo(
                    context,
                    'relative_phone'.tr,
                    introduction.relativePhone.text,
                  ),
                  _buildRowInfo(context, 'address'.tr, introduction.address.text),
                ]),
              ),
            ],
          ),
          const SizedBox(height: 30),
          _buildNoteSection(context),
        ],
      ),
    );
  }

  Widget _buildInfoGroup(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: isDark
          ? AppTheme.getPremiumCardDecoration(context)
          : BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.getPrimary(context),
            ),
          ),
          const Divider(height: 30),
          ...children,
        ],
      ),
    );
  }

  Widget _buildRowInfo(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: AppTheme.getTextSecondary(context),
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: AppTheme.getTextPrimary(context),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteSection(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: isDark
          ? AppTheme.getPremiumCardDecoration(context)
          : BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFFCD34D)),
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'additional_notes'.tr,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? AppTheme.getTextSecondary(context)
                  : Color(0xFF92400E),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            introduction.note.text,
            style: TextStyle(
              fontSize: 15,
              color: isDark
                  ? AppTheme.getTextSecondary(context)
                  : Color(0xFF92400E),
            ),
          ),
        ],
      ),
    );
  }
}
