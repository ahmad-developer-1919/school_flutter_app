// ignore_for_file: use_build_context_synchronously

import 'dart:io';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:school/screens/splash_screen.dart';
import 'package:school/theme/app_theme.dart';
import 'package:get/get.dart';
import 'package:school/detailes/detailes_controller_infor_stu.dart';
import 'package:school/servers/data_base.dart';
import 'package:school/servers/php_server.dart';
import 'package:school/widgets/premium_textField.dart';
import '../widgets/coustom_container.dart';
import '../widgets/coustom_text_fild.dart';
import '/widgets/coustom_elevated_button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  int _start = 0;
  Timer? timer;
  late DetailesControllerUsers user;
  bool _isLoading = false;
  bool isPasswordVisible = false;
  int? code;

  @override
  void initState() {
    super.initState();
    user = DetailesControllerUsers();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    setState(() {
      _start = 60;
    });

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        timer.cancel();
      } else {
        if (mounted) {
          setState(() {
            _start--;
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppTheme.getBackground(context),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: Icon(Icons.arrow_back_ios),
                  onPressed: () {
                    Get.back();
                  },
                ),
              ),
              const Icon(
                Icons.school_rounded,
                size: 80,
                color: Color(0xFF4F46E5),
              ),
              const SizedBox(height: 10),
              const Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const Text(
                "Sign up to get started!",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 30),

              Container(
                width: size.width > 500 ? 450 : size.width,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      buildPremiumTextField(
                        controller: user.username,
                        label: "Username",
                        icon: Icons.person_outline_rounded,
                      ),
                      const SizedBox(height: 15),

                      buildPremiumTextField(
                        controller: user.password,
                        label: "Password",
                        icon: Icons.lock_outline_rounded,
                        isPassword: true,
                        isPasswordVisible: isPasswordVisible,
                        putoassword: () {
                          setState(() {
                            isPasswordVisible = !isPasswordVisible;
                          });
                        },
                      ),
                      const SizedBox(height: 15),

                      buildPremiumTextField(
                        controller: user.schoolName,
                        label: "School Name",
                        icon: Icons.location_city_rounded,
                      ),
                      const SizedBox(height: 15),

                      buildPremiumTextField(
                        controller: user.locationSchool,
                        label: "Location",
                        hint: "Province/District/Village",
                        icon: Icons.map_outlined,
                      ),
                      const SizedBox(height: 15),

                      buildPremiumTextField(
                        controller: user.managerName,
                        label: "Manager Name",
                        icon: Icons.manage_accounts_outlined,
                      ),
                      const SizedBox(height: 15),

                      buildPremiumTextField(
                        controller: user.phoneNumber,
                        label: "Phone Number",
                        icon: Icons.phone_android_rounded,
                        inputType: TextInputType.phone,
                        onlyDigits: true,
                      ),
                      const SizedBox(height: 15),

                      buildPremiumTextField(
                        controller: user.email,
                        label: "Email Address",
                        icon: Icons.email_outlined,
                        inputType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: (_start == 0 && !_isLoading)
                              ? () async {
                                  if (_formKey.currentState!.validate()) {
                                    setState(() => _isLoading = true);

                                    try {
                                      if (await AuthService.hasRealInternet()) {
                                        code = await AuthService.sendEmail(
                                          user.email.text,
                                        );

                                        if (code != 0 && code != null) {
                                          Get.to(
                                            GmailTest(user: user, code: code!),
                                          );
                                          startTimer();
                                        } else {
                                          Get.snackbar(
                                            "Error",
                                            "Your gmail is uncorrect",
                                            backgroundColor: Colors.redAccent,
                                          );
                                        }
                                      }
                                    } catch (e) {
                                      _showSnack(
                                        "Error: Check internet",
                                        context,
                                      );
                                    }

                                    if (mounted) {
                                      setState(() => _isLoading = false);
                                    }
                                  }
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.getPrimary(context),
                            disabledBackgroundColor: AppTheme.getPrimary(
                              context,
                            ).withValues(alpha: 0.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 5,
                            shadowColor: AppTheme.getPrimary(
                              context,
                            ).withValues(alpha: 0.4),
                          ),
                          child: _isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : Text(
                                  _start > 0
                                      ? "Please Wait ($_start)"
                                      : "Register Now",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

final TextEditingController _loginEmail = TextEditingController();
final TextEditingController _loginPassword = TextEditingController();

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  Color _colortext = Colors.black;
  final db = DBstudents();
  bool loading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: CoustomContainer(
              width: 400,
              height: 550,
              containerColor: null,
              gradient: LinearGradient(colors: [Colors.white, Colors.grey]),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(width: 3, color: Colors.black),
              boxShadow: [BoxShadow(color: Colors.black, blurRadius: 30)],
              child: Column(
                children: [
                  CoustomContainer(
                    width: 300,
                    height: 150,
                    containerColor: null,
                    child: Column(
                      children: [
                        Icon(Icons.person, color: Colors.black, size: 70),
                        Text(
                          "Login Page",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(flex: 1),
                  CoustomTextFild(
                    width: 340,
                    controller: _loginEmail,
                    textValue: "Email",
                    icon: Icon(Icons.email, color: Colors.black, size: 30),
                  ),

                  SizedBox(height: 10),

                  CoustomTextFild(
                    putPassword: true,
                    width: 340,
                    controller: _loginPassword,
                    textValue: "password",
                    icon: Icon(Icons.lock, color: Colors.black, size: 30),
                  ),
                  SizedBox(height: 10),

                  CoustomElevatedButton(
                    lableText: loading ? "Please wait" : "Login",
                    onpressed: loading
                        ? null
                        : () async {
                            try {
                              if (await AuthService.hasRealInternet()) {
                                setState(() {
                                  loading = true;
                                });

                                var result = await AuthService.loginUser(
                                  _loginEmail.text,
                                  _loginPassword.text,
                                );

                                if (result['status'] == 'success') {
                                  if (await db.existsFile()) {
                                    db.deleteAll(table: 'users');
                                  }
                                  final userData = DetailesControllerUsers();
                                  userData.fromMap(result['user']);

                                  await db.insertStudent(
                                    table: 'users',
                                    student: userData.toMap(),
                                  );
                                  Get.snackbar(
                                    'successful'.tr,
                                    'login_successful'.tr,
                                  );
                                  Get.offAll(WrapperPage());
                                  print("object");
                                } else if (result['status'] == 'not_found') {
                                  _showSnack("User not found", context);
                                } else {
                                  _showSnack(
                                    "Error from server Try again ${result['status']}",
                                    context,
                                  );
                                }
                              } else {
                                _showSnack(
                                  "Don't connection to internet",
                                  context,
                                );
                              }
                            } catch (e) {
                              _showSnack(
                                "Error try again and check your net and gmail",
                                context,
                              );
                            } finally {
                              setState(() {
                                loading = false;
                              });
                            }
                          },
                  ),

                  Spacer(flex: 2),

                  InkWell(
                    onTapDown: (_) {
                      setState(() {
                        _colortext = Colors.red;
                      });
                    },

                    onTapUp: (_) {
                      sleep(Duration(milliseconds: 300));

                      Get.to(SignUpPage());

                      setState(() {
                        _colortext = Colors.black;
                      });
                    },

                    child: Text(
                      'I dont have account',

                      style: TextStyle(color: _colortext, fontSize: 20),
                    ),
                  ),

                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GmailTest extends StatefulWidget {
  final DetailesControllerUsers user;
  final int code;
  const GmailTest({super.key, required this.user, required this.code});

  @override
  State<GmailTest> createState() => _GmailTestState();
}

class _GmailTestState extends State<GmailTest> {
  bool isLoading = false;
  final db = DBstudents();
  final TextEditingController _passwordGmail = TextEditingController();
  int count = 0;
  Timer? timer;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Validation password ",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              CoustomTextFild(
                onlydigit: true,
                textfieldContentPading: EdgeInsets.only(top: 20),
                controller: _passwordGmail,
                iCon: Icons.password,

                hint: Text(
                  "Please enter validation password that sended to your gmail",
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 10),
              CoustomElevatedButton(
                minimumSize: Size(70, 70),
                iconName: Icons.credit_score_rounded,
                lable: isLoading
                    ? CircularProgressIndicator(color: Colors.black)
                    : Text(
                        "Validation",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                onpressed: isLoading
                    ? null
                    : () async {
                        setState(() {
                          isLoading = true;
                        });

                        if (int.tryParse(_passwordGmail.text) == widget.code) {
                          try {
                            Map<String, dynamic> result =
                                await AuthService.registerUser(
                                  widget.user.toMap(),
                                );
                            if (result['status'] == "success") {
                              _showSnack("Register was succesfuly", context);

                              Get.to(LoginPage());
                            } else if (result['status'] == "exists") {
                              _showSnack("email already exists", context);
                            } else {
                              _showSnack("${result['status']}", context);
                            }
                          } catch (e) {
                            _showSnack(
                              "Error in server, try again $e",
                              context,
                            );
                          }
                        } else {
                          _showSnack("Code is not correct", context);
                        }
                        setState(() {
                          if (mounted) {
                            isLoading = false;
                          }
                        });
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _showSnack(String data, BuildContext context) {
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..removeCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(data)));
}
