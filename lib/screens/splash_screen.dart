import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:lottie/lottie.dart';
import 'package:school/screens/block_page.dart';
import 'package:school/screens/home.dart';
import 'package:school/screens/signup_page.dart';
import 'package:school/servers/data_base.dart';
import 'package:school/servers/php_server.dart';
import 'package:school/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 5), () async {
      final db = DBstudents();
      final user = await db.getAllStudents(table: 'users');
      if (user.isNotEmpty) {
        Get.offAll(PasswordPage());
      } else {
        Get.offAll(WrapperPage());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 30, right: 100),
            child: Align(
              alignment: Alignment.center,
              child: Lottie.asset(
                'assets/icon/Exams_Preparation.json',
                width: 500,
                height: 600,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Icon(Icons.flash_on, size: 100, color: Colors.white),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 35),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: AppTheme.lightCardGradientspecial
                      .map((color) => color.withValues(alpha: 1))
                      .toList(),
                ).createShader(bounds),
                child: Text(
                  'School Management System',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PasswordPage extends StatefulWidget {
  const PasswordPage({super.key});

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage> {
  TextEditingController currentPassword = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 500,
          padding: EdgeInsets.symmetric(horizontal: 100, vertical: 20),
          margin: EdgeInsets.all(30),
          decoration: AppTheme.getPremiumCardDecoration(context),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.lock, size: 80, color: Colors.blue),
              Text(
                'password'.tr,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: currentPassword,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.black.withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 80,
                  vertical: 10,
                ),
                child: ElevatedButton(
                  onPressed: () async {
                    final db = DBstudents();
                    final password = await db.getFromColumn(
                      table: 'users',
                      column: 'password',
                    );

                    if (password.first['password'] == currentPassword.text) {
                      Get.offAll(WrapperPage());
                    } else {
                      Get.snackbar(
                        'error'.tr,
                        'incorect_password'.tr,
                        backgroundColor: AppTheme.getError(context),
                      );
                    }
                  },
                  style: AppTheme.getPrimaryButtonStyle(context),
                  child: SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: Icon(Icons.output_outlined, size: 30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WrapperPage extends StatefulWidget {
  const WrapperPage({super.key});

  @override
  State<WrapperPage> createState() => _WrapperPageState();
}

class _WrapperPageState extends State<WrapperPage> {
  late Future<Map<String, dynamic>> _userFuture;

  @override
  void initState() {
    super.initState();
    _userFuture = _load();
  }

  Future<Map<String, dynamic>> _load() async {
    var userList = (await DBstudents().getAllStudents(table: 'users'));
    if (userList.isEmpty) {
      return {};
    }

    var userData = userList.first;

    if (await AuthService.hasRealInternet()) {
      final result = await AuthService.checkStatus(
        userData['id'],
        "checkStatus",
      );

      if (result['status'] == 'success') {
        var newStatus = int.tryParse(result['user']['user_status'].toString());
        var warning = result['user']['warning'];
        await DBstudents().updateStudent(
          table: 'users',
          where: 'id',
          value: userData['id'],
          student: {'user_status': newStatus, 'warning': warning},
        );

        userData = Map<String, dynamic>.from(userData);
        userData['user_status'] = newStatus;
      }
    }
    return userData;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Map<String, dynamic>>(
        future: _userFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: Please try again register ${snapshot.error}",
                style: TextStyle(color: Colors.red, fontSize: 20),
              ),
            );
          }

          final user = snapshot.data ?? {};

          if (user.isNotEmpty) {
            var status = user['user_status'];
            if (status == 1) {
              return const Home();
            } else if (status == 2) {
              return WarningPage(warning: user['warning']);
            } else if (status == 3) {
              return DeletePage(warning: user['warning']);
            } else {
              return BlockPage(warning: user['warning']);
            }
          } else {
            return const LoginPage();
          }
        },
      ),
    );
  }
}
