import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:school/screens/home.dart';
import 'package:school/screens/signup_page.dart';
import 'package:school/screens/splash_screen.dart';
import 'package:school/servers/data_base.dart';
import 'package:school/widgets/coustom_container.dart';

class BlockPage extends StatefulWidget {
  final warning;
  const BlockPage({super.key, required this.warning});

  @override
  State<BlockPage> createState() => _BlockPageState();
}

class _BlockPageState extends State<BlockPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CoustomContainer(
          width: 500,

          containerColor: Color.fromARGB(255, 255, 0, 0).withValues(alpha: 0.5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.block, weight: 100, size: 100),
              SizedBox(height: 50),
              Text(
                'Your access denied \n please contact  with under Phone: 0728537829\n{${widget.warning}}',
                style: TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 10),
              IconButton(
                onPressed: () {
                  Get.offAll(() => const WrapperPage());
                },

                icon: Icon(Icons.refresh, size: 30),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WarningPage extends StatefulWidget {
  final warning;
  const WarningPage({super.key, required this.warning});

  @override
  State<WarningPage> createState() => _WarningPageState();
}

class _WarningPageState extends State<WarningPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CoustomContainer(
          width: 500,

          containerColor: Color.fromARGB(
            255,
            255,
            238,
            0,
          ).withValues(alpha: 0.5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.warning, weight: 100, size: 100),
              SizedBox(height: 50),
              Text(
                "This is a warning: you broke the rules for more information you can contact with under Phone: 0728537829\n{${widget.warning}}",
                style: TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 10),
              IconButton(
                onPressed: () {
                  Get.offAll(() => const Home());
                },

                icon: Icon(Icons.refresh, size: 30),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DeletePage extends StatefulWidget {
  final warning;
  const DeletePage({super.key, required this.warning});

  @override
  State<DeletePage> createState() => _DeletePageState();
}

class _DeletePageState extends State<DeletePage> {
  @override
  void initState() {
    deleteDataBase();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CoustomContainer(
          width: 500,
          containerColor: Color.fromARGB(255, 255, 0, 0).withValues(alpha: 0.5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.delete_forever_outlined, weight: 100, size: 100),
              SizedBox(height: 50),
              Text(
                "This is a guiding message: your account because broke the rules deleted for more information you can contact with under Phone: 0728537829\n{${widget.warning}}",
                style: TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 10),
              IconButton(
                onPressed: () {
                  Get.offAll(() => const LoginPage());
                },

                icon: Icon(Icons.refresh, size: 30),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> deleteDataBase() async {
    try {
      final db = DBstudents();
      File file = File((await db.database).path);
      if (await db.existsFile()) {
        await db.closeDB();
        await file.delete();
      }
    } catch (e) {}
  }
}
