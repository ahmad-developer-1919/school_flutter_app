import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:school/screens/splash_screen.dart';
import 'package:school/servers/data_base.dart';
import 'package:school/servers/php_server.dart';
import 'package:school/theme/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  static void show(BuildContext context) {
    Get.to(
      () => const Setting(),
      transition: Transition.rightToLeft,
      fullscreenDialog: true,
    );
  }

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  int _innerIndex = 0;
  double _currentProgress = 0.0;
  bool _isExporting = false;

  final Duration _animDuration = const Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.getBackground(context),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.getPrimary(context).withValues(alpha: 0.1),
                    AppTheme.getBackground(context),
                    AppTheme.getSecondary(context).withValues(alpha: 0.05),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16.0,
                    horizontal: 8,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        width: 90,
                        decoration: BoxDecoration(
                          color: AppTheme.getSurface(
                            context,
                          ).withValues(alpha: 0.6),
                          border: Border.all(
                            color: AppTheme.getBorder(
                              context,
                            ).withValues(alpha: 0.5),
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: NavigationRail(
                          backgroundColor: Colors.transparent,
                          selectedIndex: _innerIndex,
                          onDestinationSelected: (index) =>
                              setState(() => _innerIndex = index),
                          labelType: NavigationRailLabelType.selected,
                          groupAlignment: 0.0,
                          useIndicator: true,
                          indicatorColor: AppTheme.getPrimary(
                            context,
                          ).withValues(alpha: 0.2),
                          indicatorShape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          selectedIconTheme: IconThemeData(
                            color: AppTheme.getPrimary(context),
                            size: 30,
                          ),
                          unselectedIconTheme: IconThemeData(
                            color: AppTheme.getTextTertiary(context),
                            size: 24,
                          ),
                          selectedLabelTextStyle: TextStyle(
                            color: AppTheme.getPrimary(context),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          destinations: destinations,
                        ),
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _getTitle(_innerIndex),
                              style: AppTheme.getHeadingStyle(context),
                            ),
                            IconButton(
                              style: IconButton.styleFrom(
                                backgroundColor: AppTheme.getError(
                                  context,
                                ).withValues(alpha: 0.1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: Icon(
                                Icons.close,
                                color: AppTheme.getError(context),
                              ),
                              onPressed: () => Get.back(),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: AnimatedSwitcher(
                          duration: _animDuration,
                          transitionBuilder:
                              (Widget child, Animation<double> animation) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: SlideTransition(
                                    position: Tween<Offset>(
                                      begin: const Offset(0.0, 0.05),
                                      end: Offset.zero,
                                    ).animate(animation),
                                    child: child,
                                  ),
                                );
                              },
                          child: Container(
                            key: ValueKey<int>(_innerIndex),
                            width: double.infinity,
                            margin: const EdgeInsets.only(
                              right: 16,
                              bottom: 16,
                              top: 0,
                              left: 16,
                            ),
                            padding: const EdgeInsets.all(24),
                            decoration: AppTheme.getPremiumCardDecoration(
                              context,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: SingleChildScrollView(
                                child: switch (_innerIndex) {
                                  0 => language(),
                                  1 => theme(),
                                  2 => security(),
                                  3 => backup(),
                                  4 => update(),
                                  5 => aboutUs(),
                                  _ => Center(
                                    child: Text(
                                      "In to setting page number $_innerIndex",
                                    ),
                                  ),
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<NavigationRailDestination> get destinations => [
    NavigationRailDestination(
      icon: Icon(Icons.translate_rounded),
      selectedIcon: Icon(Icons.language_rounded),
      label: Text('language'.tr),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.dark_mode_outlined),
      selectedIcon: Icon(Icons.dark_mode_rounded),
      label: Text('theme'.tr),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.security_outlined),
      selectedIcon: Icon(Icons.security_rounded),
      label: Text('security'.tr),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.backup_outlined),
      selectedIcon: Icon(Icons.backup_rounded),
      label: Text('backup'.tr),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.system_update_outlined),
      selectedIcon: Icon(Icons.system_update_rounded),
      label: Text('update'.tr),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.info_outline_rounded),
      selectedIcon: Icon(Icons.info_rounded),
      label: Text('about_us'.tr),
    ),
  ];

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'language_setting'.tr;
      case 1:
        return 'app_appearance'.tr;
      case 2:
        return 'security_password'.tr;
      case 3:
        return 'data_backup'.tr;
      case 4:
        return 'system_update'.tr;
      case 5:
        return 'about_us_info'.tr;
      default:
        return 'settings'.tr;
    }
  }

  Widget language() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 20),

        _buildLanguageOption(context, 'english'.tr, 'US', () async {
          final db = DBstudents();
          final user = await db.getAllStudents(table: 'users');
          final id = user.first['id'];
          db.updateStudent(
            table: 'users',
            where: 'id',
            value: id,
            student: {'language': 'en'},
          );
          Get.updateLocale(const Locale('en', 'US'));
        }),
        const SizedBox(height: 16),
        _buildLanguageOption(context, 'persian'.tr, 'IR', () async {
          final db = DBstudents();
          final user = await db.getAllStudents(table: 'users');
          final id = user.first['id'];
          db.updateStudent(
            table: 'users',
            where: 'id',
            value: id,
            student: {'language': 'fa'},
          );
          Get.updateLocale(const Locale('fa', 'IR'));
        }),
        const SizedBox(height: 16),
        _buildLanguageOption(context, 'arabic'.tr, 'SA', () async {
          final db = DBstudents();
          final user = await db.getAllStudents(table: 'users');
          final id = user.first['id'];
          db.updateStudent(
            table: 'users',
            where: 'id',
            value: id,
            student: {'language': 'ar'},
          );
          Get.updateLocale(const Locale('ar', 'SA'));
        }),
        const SizedBox(height: 16),
        _buildLanguageOption(context, 'pashto'.tr, 'AF', () async {
          final db = DBstudents();
          final user = await db.getAllStudents(table: 'users');
          final id = user.first['id'];
          db.updateStudent(
            table: 'users',
            where: 'id',
            value: id,
            student: {'language': 'ps'},
          );
          Get.updateLocale(const Locale('ps', 'AF'));
        }),
      ],
    );
  }

  Widget theme() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildThemeCard(
          context,
          title: 'light_mode'.tr,
          icon: Icons.wb_sunny_rounded,
          isActive: !isDark,
          color: Colors.orangeAccent,
          onTap: () async {
            final db = DBstudents();
            final user = await db.getAllStudents(table: 'users');
            final id = user.first['id'];
            db.updateStudent(
              table: 'users',
              where: 'id',
              value: id,
              student: {'theme': 'light'},
            );
            Get.changeThemeMode(ThemeMode.light);
            
          },
        ),
        const SizedBox(height: 20),

        _buildThemeCard(
          context,
          title: 'dark_mode'.tr,
          icon: Icons.nightlight_round,
          isActive: isDark,
          color: Colors.indigoAccent,
          onTap: () async {
            final db = DBstudents();
            final user = await db.getAllStudents(table: 'users');
            final id = user.first['id'];
            db.updateStudent(
              table: 'users',
              where: 'id',
              value: id,
              student: {'theme': 'dark'},
            );
            Get.changeThemeMode(ThemeMode.dark);
          },
        ),
      ],
    );
  }

  FutureBuilder<Map<String, dynamic>> security() {
    final db = DBstudents();
    return FutureBuilder(
      future: db.getAllStudents(table: "users").then((value) => value.first),
      builder: (context, snapshot) {
        TextEditingController oldPassword = TextEditingController();
        TextEditingController newPassword = TextEditingController();

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Text(
              "Error: ${snapshot.error}",
              style: TextStyle(color: AppTheme.getError(context)),
            ),
          );
        }

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock_person_rounded,
              size: 80,
              color: AppTheme.getPrimary(context).withValues(alpha: 0.8),
            ),
            const SizedBox(height: 30),

            _buildPremiumTextField(
              context,
              controller: oldPassword,
              label: 'current_password'.tr,
              icon: Icons.vpn_key_outlined,
            ),
            const SizedBox(height: 20),
            _buildPremiumTextField(
              context,
              controller: newPassword,
              label: 'new_password'.tr,
              icon: Icons.password,
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: AppTheme.getPrimaryButtonStyle(context),
                onPressed: () async {
                  // === LOGIC PRESERVED EXACTLY ===
                  final user = snapshot.data;
                  String Password = user?['password'] ?? '';
                  String email = user?['email'] ?? '';
                  if (Password == oldPassword.text) {
                    final internet = await AuthService.hasRealInternet();
                    if (internet) {
                      final result = await AuthService.updatePassword(
                        newPassword: newPassword.text,
                        email: email,
                        oldPassword: oldPassword.text,
                      );
                      print("result: $result");
                      if (result['status'] == "success") {
                        db.updateStudent(
                          table: 'users',
                          where: "password",
                          value: oldPassword.text.trim(),
                          student: {'password': newPassword.text},
                        );
                        ScaffoldMessenger.of(context)
                          ..removeCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              backgroundColor: AppTheme.getSuccess(context),
                              content: Text('update_password_successfully'.tr),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                      } else {
                        ScaffoldMessenger.of(context)
                          ..removeCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              backgroundColor: AppTheme.getError(context),
                              content: Text(
                                result['message'] ?? 'error_server'.tr,
                              ),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                      }
                    } else {
                      ScaffoldMessenger.of(context)
                        ..removeCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            backgroundColor: AppTheme.getError(context),
                            content: Text('check_internet'.tr),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                    }
                  } else {
                    ScaffoldMessenger.of(context)
                      ..removeCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          backgroundColor: AppTheme.getError(context),
                          content: Text('update_password_unsuccessfully'.tr),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                  }
                  setState(() {});
                  // ==============================
                },
                icon: const Icon(Icons.check_circle_outline),
                label: Text(
                  'change_password'.tr,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget aboutUs() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.getPrimary(context).withValues(alpha: 0.1),
              border: Border.all(color: AppTheme.getPrimary(context), width: 2),
            ),
            child: Icon(
              Icons.school_rounded,
              size: 60,
              color: AppTheme.getPrimary(context),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            "School Management Pro",
            style: AppTheme.getHeadingStyle(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            "Version 1.0.5",
            style: AppTheme.getCaptionStyle(context),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 30),

          Text(
            "Designed with 👨‍💻 for better education.",
            style: AppTheme.getBodyStyle(context),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          Text(
            "An achievement of the students of Mawlana Muhammad Azam's school",
            // "An achievement of the Technical Institute students",
            style: AppTheme.getBodyStyle(context),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          Container(
            width: 300,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],

              image: const DecorationImage(
                image: AssetImage('assets/about_us/PyKalier.png'),
                fit: BoxFit.fill,
              ),
            ),
          ),

          const SizedBox(height: 30),

          Text(
            "Address: Afghanistan-Herat-Gulha Square-Fahim Market-Shop-PyKalier",
            style: AppTheme.getBodyStyle(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget backup() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.cloud_sync_rounded,
            size: 80,
            color: AppTheme.getSecondary(context),
          ),
          const SizedBox(height: 30),

          if (_isExporting) ...[
            Container(
              color: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  LinearProgressIndicator(
                    value: _currentProgress,
                    borderRadius: BorderRadius.circular(10),
                    minHeight: 10,
                    backgroundColor: AppTheme.getBorder(context),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppTheme.getPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${(_currentProgress * 100).toInt()}%",
                    style: AppTheme.getSubheadingStyle(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],

          _buildActionButton(
            context,
            label: 'export_backup'.tr,
            icon: Icons.upload_file,
            color: AppTheme.getPrimary(context),
            isBusy: _isExporting,
            onTap: () async {
              // === LOGIC PRESERVED ===
              setState(() {
                _isExporting = true;
                _currentProgress = 0.0;
              });
              bool success = await exportDatabase((p) {
                setState(() {
                  _currentProgress = p;
                });
              });
              setState(() {
                _isExporting = false;
              });
              if (success) {
                Get.snackbar(
                  'success'.tr,
                  'backup_success'.tr,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
              } else {
                Get.snackbar(
                  'error'.tr,
                  'backup_failed'.tr,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
              }
            },
          ),

          const SizedBox(height: 20),

          _buildActionButton(
            context,
            label: 'import_backup'.tr,
            icon: Icons.download_for_offline,
            color: AppTheme.getSecondary(context),
            isBusy: _isExporting,
            onTap: () async {
              // === LOGIC PRESERVED ===
              setState(() {
                _isExporting = true;
                _currentProgress = 0.0;
              });
              String result = await importAndMergeDatabase((p) {
                setState(() {
                  _currentProgress = p;
                });
              });
              setState(() {
                _isExporting = false;
              });
              if (result.startsWith('success'.tr)) {
                Get.snackbar(
                  'done'.tr,
                  result,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
                Get.to(WrapperPage());
              } else {
                Get.snackbar(
                  'error'.tr,
                  result,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
              }
            },
          ),
        ],
      ),
    );
  }

  FutureBuilder<Map<String, dynamic>> update() {
    final db = DBstudents();
    return FutureBuilder(
      future: loadUpdate(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Text(
              "${"error".tr}: ${snapshot.error}",
              style: TextStyle(color: AppTheme.getError(context)),
            ),
          );
        }
        if (snapshot.data == null) return Text("No data found");
        final user = snapshot.data!['user'];
        if (user.isEmpty) return const Center(child: Text("No data found"));

        final updateStatus =
            user['update_status'] != null && user['update_status'] == "1";
        final internet = snapshot.data!['internet'];

        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color:
                      (updateStatus
                              ? AppTheme.getSuccess(context)
                              : AppTheme.getWarning(context))
                          .withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  updateStatus
                      ? Icons.download_done_rounded
                      : Icons.system_security_update_good,
                  size: 60,
                  color: updateStatus
                      ? AppTheme.getSuccess(context)
                      : AppTheme.getWarning(context),
                ),
              ),
              const SizedBox(height: 30),

              _buildActionButton(
                context,
                label: 'update_check'.tr,
                icon: Icons.refresh_rounded,
                color: AppTheme.getInfo(context),
                isBusy: false,
                onTap: () async {
                  // === LOGIC PRESERVED ===
                  try {
                    if (internet) {
                      final updateAvailable = await AuthService.checkUpdate();
                      if (updateAvailable['status'] == "success") {
                        final status = updateAvailable['data']['key_s'];
                        setState(() {
                          db.updateStudent(
                            table: 'users',
                            where: 'id',
                            value: user['id'],
                            student: {'update_status': status},
                          );
                        });
                      } else {
                        Get.snackbar(
                          "Error",
                          "Error from server",
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      }

                      final Uri uri = Uri.parse(
                        updateAvailable['data']['key_v'],
                      );
                      if (updateAvailable['data']['key_s'] == "1" &&
                          await canLaunchUrl(uri)) {
                        Get.snackbar(
                          'update'.tr,
                          'update_available'.tr,
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                        );
                        await launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        );
                      } else {
                        Get.snackbar(
                          "Info",
                          "App is up to date",
                          backgroundColor: Colors.blue,
                          colorText: Colors.white,
                        );
                      }
                    } else {
                      Get.snackbar(
                        'error'.tr,
                        'check_internet'.tr,
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );
                    }
                  } catch (e) {}
                  // =======================
                },
              ),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.getSurface(context).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.getBorder(context).withValues(alpha: 0.5),
                  ),
                ),
                child: Text(
                  updateStatus
                      ? 'new_version_available'.tr
                      : 'new_version_unavailable'.tr,
                  style: TextStyle(
                    color: updateStatus
                        ? AppTheme.getSuccess(context)
                        : AppTheme.getTextSecondary(context),
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    String text,
    String flagCode,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 300,
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.getCard(context).withValues(alpha: 0.8),
                AppTheme.getCard(context).withValues(alpha: 0.5),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppTheme.getPrimary(context).withValues(alpha: 0.3),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text, style: AppTheme.getSubheadingStyle(context)),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.getPrimary(context).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  flagCode,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.getPrimary(context),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required bool isActive,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 300,
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: isActive
              ? color.withValues(alpha: 0.2)
              : AppTheme.getSurface(context).withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? color : AppTheme.getBorder(context),
            width: isActive ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isActive ? color : AppTheme.getTextTertiary(context),
              size: 30,
            ),
            const SizedBox(width: 20),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                color: isActive ? color : AppTheme.getTextSecondary(context),
              ),
            ),
            const Spacer(),
            if (isActive) Icon(Icons.check_circle, color: color),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumTextField(
    BuildContext context, {
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.getSurface(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(color: AppTheme.getTextPrimary(context)),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppTheme.getPrimary(context)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: AppTheme.getPrimary(context),
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Color color,
    required bool isBusy,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 280,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: color.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: isBusy ? null : onTap,
        child: isBusy
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon),
                  const SizedBox(width: 12),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Future<Map<String, dynamic>> loadUpdate() async {
    final db = DBstudents();
    try {
      final List<dynamic> results = await Future.wait([
        db.getAllStudents(table: "users"),
        AuthService.hasRealInternet(),
      ]);
      List<Map<String, dynamic>> user = results[0];
      var internet = results[1];
      if (user.isNotEmpty) {
        return {'user': user.first, 'internet': internet};
      } else {
        return {};
      }
    } catch (e) {
      return {};
    }
  }
}
