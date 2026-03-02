import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:school/detailes/calculate.dart';
import 'package:school/detailes/detailes_class/detailes_class.dart';
import 'package:school/detailes/detailes_controller_infor_stu.dart';
import 'package:school/screens/classes_page.dart';
import 'package:school/screens/educational_years_page.dart';
import 'package:school/screens/introduction_page.dart';
import 'package:school/screens/scores_students_page.dart';
import 'package:school/screens/setting.dart';
import 'package:school/screens/students_Page%20.dart';
import 'package:school/widgets/navigationbottombar.dart';
import 'package:school/widgets/providers.dart';
import 'dart:ui';
import 'package:path/path.dart' as p;
import 'package:school/theme/app_theme.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  int currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    EducationalYears(),
    ClassesPage(),
    StudentsPage(),
    IntroductionPage(),
    Setting(),
  ];

  List<NavItemData> get items => [
    NavItemData(label: 'home'.tr, icon: FontAwesomeIcons.house),
    NavItemData(label: 'years'.tr, icon: FontAwesomeIcons.calendarDays),
    NavItemData(label: 'classes'.tr, icon: FontAwesomeIcons.rectangleList),
    NavItemData(label: 'students'.tr, icon: FontAwesomeIcons.addressBook),
    NavItemData(label: 'individuals'.tr, icon: FontAwesomeIcons.user),
    NavItemData(label: 'setting'.tr, icon: Icons.settings),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isRtlLanguage = Get.locale?.languageCode == 'fa';
    final TextDirection currentDirection = isRtlLanguage
        ? TextDirection.rtl
        : TextDirection.ltr;
    final selectedAccent = Theme.of(context).colorScheme.primary;
    return Scaffold(
      extendBody: true,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          children: [
            Directionality(
              textDirection: currentDirection,
              child: buildGlassyNavRail(
                selectedAccent: selectedAccent,
                currentIndex: currentIndex,
                items: items,
                onItemSelected: (index) {
                  if (index == 5) {
                    Setting.show(context);
                  } else {
                    setState(() {
                      currentIndex = index;
                    });
                  }
                },
              ),
            ),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Expanded(
                child: Stack(
                  children: [
                    Container(color: Theme.of(context).scaffoldBackgroundColor),
                    IndexedStack(index: currentIndex, children: _pages),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _entranceController;
  String whichIdOrName = "name";
  int targetClass = 1;
  final TextEditingController _classController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<HomeProvider>().fetchAllData();
      }
    });
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _classController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtlLanguage = Get.locale?.languageCode == 'fa';
    final TextDirection currentDirection = isRtlLanguage
        ? TextDirection.rtl
        : TextDirection.ltr;
    final homeProvider = context.watch<HomeProvider>();
    final data = homeProvider.data;
    final Map<String, dynamic> user =
        (data?.users == null || data!.users.isEmpty) ? {} : data.users.first;
    return Directionality(
      textDirection: currentDirection,
      child: Scaffold(
        extendBodyBehindAppBar: true,

        appBar: _buildModernAppBar(user),
        body: Stack(
          children: [
            _buildAnimatedBackground(),
            SafeArea(
              child: homeProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : data == null
                  ? const Center(
                      child: Text(
                        "Failed to load data. Please try again later.",
                      ),
                    )
                  : SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          FadeTransition(
                            opacity: _entranceController,
                            child: _buildWelcomeHeader(user),
                          ),

                          const SizedBox(height: 25),

                          FadeTransition(
                            opacity: _entranceController,
                            child: _buildAdvancedSearch(
                              allIndividuals: data.totalIntroduction,
                              allStudents: data.totalStudents,
                              targetClass: targetClass,
                              which: whichIdOrName,
                              documentPath: data.documentPath,
                            ),
                          ),

                          const SizedBox(height: 25),

                          SlideTransition(
                            position:
                                Tween<Offset>(
                                  begin: const Offset(0, 0.2),
                                  end: Offset.zero,
                                ).animate(
                                  CurvedAnimation(
                                    parent: _entranceController,
                                    curve: Curves.easeOutBack,
                                  ),
                                ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _buildStatCard(
                                    title: 'total_registrations'.tr,
                                    count: data.totalIntroduction.length,
                                    icon: FontAwesomeIcons.users,
                                    color1: AppTheme.getPrimary(context),
                                    color2: AppTheme.getSecondary(context),
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: _buildStatCard(
                                    title: 'total_students'.tr,
                                    count: data.totalStudents.length,
                                    icon: FontAwesomeIcons.idCard,
                                    color1: AppTheme.getAccent(context),
                                    color2: AppTheme.getSuccess(context),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 50),

                          Padding(
                            padding: const EdgeInsets.only(
                              left: 10,
                              bottom: 15,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  FontAwesomeIcons.trophy,
                                  color: AppTheme.getWarning(context),
                                  size: 28,
                                ),
                                const SizedBox(width: 15),
                                Text(
                                  "${"top_students".tr} (${'elites'.tr})",
                                  style: AppTheme.getHeadingStyle(
                                    context,
                                  ).copyWith(fontSize: 26, fontFamily: 'Arial'),
                                ),
                              ],
                            ),
                          ),

                          _buildElitesList(data.elites),

                          const SizedBox(height: 50),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildModernAppBar(Map<String, dynamic> userData) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(color: Colors.white.withValues(alpha: 0.2)),
        ),
      ),
      title: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [Colors.blueAccent, Colors.purpleAccent],
        ).createShader(bounds),
        child: Text(
          'school_management'.tr,
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: () {
            context.read<HomeProvider>().refreshAfterAdd();
          },
          icon: Icon(
            Icons.refresh_outlined,
            color: AppTheme.getPrimary(context),
          ),
        ),
        SizedBox(width: 10),
      ],
      leadingWidth: 100,
      leading: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.account_circle_outlined,
              color: AppTheme.getTextSecondary(context),
            ),
            onPressed: () {
              showUserInfoDialog(context, userData);
            },
          ),
          IconButton(
            icon: Icon(
              Icons.calculate_rounded,
              color: AppTheme.getTextSecondary(context),
            ),
            onPressed: () {
              showCalculator(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF000000),
                  const Color(0xFF0A0A0A),
                  const Color(0xFF0F0F0F),
                ]
              : [
                  const Color(0xFFE0F7FA),
                  const Color(0xFFFFF3E0),
                  const Color(0xFFF3E5F5),
                ],
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader(Map<String, dynamic> user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${"welcome".tr}, ${user['user_name']}",
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w900,
            color: Colors.blueGrey.shade800,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'today'.tr,
          style: TextStyle(fontSize: 16, color: Colors.blueGrey.shade600),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required int count,
    required IconData icon,
    required Color color1,
    required Color color2,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 175,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: color1.withValues(alpha: isDark ? 0.6 : 0.4),
            blurRadius: isDark ? 25 : 15,
            offset: const Offset(0, 10),
            spreadRadius: isDark ? 2 : 0,
          ),
          if (isDark)
            BoxShadow(
              color: const Color(0xFF000000).withValues(alpha: 0.8),
              blurRadius: 30,
              offset: const Offset(0, 15),
              spreadRadius: 1,
            ),
        ],
        border: isDark
            ? Border.all(color: const Color(0xFF1A1A1A), width: 1)
            : null,
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Icon(
              icon,
              size: 120,
              color: Colors.white.withValues(alpha: isDark ? 0.15 : 0.2),
            ),
          ),
          Padding(
            padding: const EdgeInsetsGeometry.symmetric(
              horizontal: 25,
              vertical: 25,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: isDark ? 0.2 : 0.3),
                    borderRadius: BorderRadius.circular(12),
                    border: isDark
                        ? Border.all(color: const Color(0xFF1A1A1A), width: 1)
                        : null,
                  ),
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
                TweenAnimationBuilder<int>(
                  tween: IntTween(begin: 0, end: count),
                  duration: const Duration(seconds: 7),
                  builder: (context, value, child) {
                    return Text(
                      "$value",
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: isDark
                            ? [
                                Shadow(
                                  color: const Color(
                                    0xFF000000,
                                  ).withValues(alpha: 0.8),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                    );
                  },
                ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildElitesList(List<Map<String, dynamic>> elites) {
    if (elites.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(child: Text('no_elite_students'.tr)),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: elites.length,
      itemBuilder: (context, index) {
        final student = elites[index];
        final isTop3 = index < 3;

        Color medalColor = Colors.grey.shade300;
        if (index == 0) medalColor = const Color(0xFFFFD700);
        if (index == 1) medalColor = const Color(0xFFC0C0C0);
        if (index == 2) medalColor = const Color(0xFFCD7F32);

        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: Duration(milliseconds: 500 + (index * 100)),
          curve: Curves.easeOutQuart,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 50 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: AppTheme.getCard(context),
                    borderRadius: BorderRadius.circular(20),
                    border: isTop3
                        ? Border.all(color: medalColor, width: 2)
                        : null,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.1),
                        spreadRadius: 2,
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: isTop3
                          ? medalColor.withValues(alpha: 0.2)
                          : Colors.blue.shade50,
                      child: isTop3
                          ? Icon(
                              FontAwesomeIcons.crown,
                              color: medalColor,
                              size: 22,
                            )
                          : Text(
                              "${index + 1}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black54,
                              ),
                            ),
                    ),
                    title: Text(
                      "${student['firstName']} ${student['fatherName']}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Text(
                      "${'year'.tr}: ${student['year']} - ${'class'.tr}: ${classes[student['className']]}",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        gradient: isTop3
                            ? LinearGradient(
                                colors: [
                                  medalColor,
                                  medalColor.withValues(alpha: 0.7),
                                ],
                              )
                            : LinearGradient(
                                colors: [
                                  Colors.blue.shade400,
                                  Colors.blue.shade300,
                                ],
                              ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: (isTop3 ? medalColor : Colors.blue)
                                .withValues(alpha: 0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        "${student['total']}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showFilterSettings() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                "search_filters".tr,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioGroup<String>(
                    groupValue: whichIdOrName,
                    onChanged: (val) {
                      setDialogState(() => whichIdOrName = val!);
                    },
                    child: Column(
                      children: [
                        RadioListTile<String>(
                          title: Text('name'.tr),
                          value: "name",
                        ),
                        RadioListTile<String>(
                          title: Text('base_number'.tr),
                          value: "baseNumber",
                        ),
                      ],
                    ),
                  ),
                  const Divider(),

                  TextField(
                    maxLength: 2,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    controller: _classController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'class_number'.tr,
                      prefixIcon: const Icon(Icons.school, size: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      targetClass = int.tryParse(_classController.text) ?? 1;
                    });
                    Navigator.pop(context);
                  },
                  child: Text('apply_filters'.tr),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildAdvancedSearch({
    required List<Map<String, dynamic>> allIndividuals,
    required List<Map<String, dynamic>> allStudents,
    required String which,
    required int targetClass,
    required String documentPath,
  }) {
    return Autocomplete<Map<String, dynamic>>(
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text == '') {
          return const Iterable<Map<String, dynamic>>.empty();
        }

        final String searchTerm = textEditingValue.text.toLowerCase();

        return allStudents.where((Map<String, dynamic> student) {
          final bool matchClass = student['className'] == targetClass;
          if (!matchClass) return false;
          if (which == "name") {
            final String name = student['firstName'].toString().toLowerCase();
            return name.contains(searchTerm);
          } else if (which == "baseNumber") {
            final String baseNumber = student['baseNumber'].toString();
            return baseNumber.contains(searchTerm);
          }
          return false;
        });
      },

      displayStringForOption: which == "name"
          ? (Map<String, dynamic> option) => option['firstName']
          : (Map<String, dynamic> option) => option['baseNumber'],
      optionsViewBuilder: (context, onSelected, options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 10,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: MediaQuery.of(context).size.width - 40,
              height: 300,
              decoration: BoxDecoration(
                color: AppTheme.getSurface(context),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: options.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (BuildContext context, int index) {
                  final Map<String, dynamic> student = options.elementAt(index);
                  final individual = allIndividuals.firstWhere(
                    (e) => e['baseNumber'] == student['baseNumber'],
                  );
                  final String imagePath = p.join(
                    documentPath,
                    individual['image1'],
                  );

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blueAccent.shade100,
                      foregroundImage: FileImage(File(imagePath)),
                      child: Text(
                        individual['firstName'][0],
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      "${individual['firstName']} ${individual['fatherName']}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Text(
                      "${'id'.tr}: ${student['id']} | ${'year'.tr}: ${student['year']} - ${'class'.tr}: ${student['className']}",
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {
                      onSelected(student);
                    },
                  );
                },
              ),
            ),
          ),
        );
      },

      fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.1),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.getTextSecondary(context),
            ),
            decoration: InputDecoration(
              hintText: 'search'.tr,
              hintStyle: TextStyle(color: AppTheme.getTextTertiary(context)),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Icon(
                  FontAwesomeIcons.magnifyingGlass,
                  color: Colors.blueAccent.shade200,
                  size: 20,
                ),
              ),
              suffixIcon: Container(
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: IconButton(
                  icon: const Icon(Icons.tune, color: Colors.blueAccent),
                  onPressed: _showFilterSettings,
                ),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),
            ),
          ),
        );
      },

      onSelected: (Map<String, dynamic> selection) {
        final studemtModel = DetailesControllerStudents.fromMap(selection);
        Get.to(InformationStudentsPage(students: studemtModel));
      },
    );
  }

  void showUserInfoDialog(BuildContext context, Map<String, dynamic> userData) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(0),
            decoration: BoxDecoration(
              color: AppTheme.getSurface(context),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDialogHeader(userData),

                Flexible(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Column(
                      children: [
                        _buildInfoRow(
                          Icons.school,
                          'school'.tr,
                          userData['school_name'],
                        ),
                        _buildInfoRow(
                          Icons.location_on,
                          'location'.tr,
                          userData['location_school'],
                        ),
                        _buildInfoRow(
                          Icons.person_outline,
                          'manager'.tr,
                          userData['manager_name'],
                        ),
                        _buildInfoRow(
                          Icons.phone,
                          'phone'.tr,
                          userData['phone_number'],
                        ),
                        _buildInfoRow(
                          Icons.email,
                          'email'.tr,
                          userData['email'],
                        ),
                        _buildInfoRow(
                          Icons.calendar_today,
                          'date'.tr,
                          userData['time'],
                        ),
                        SizedBox(height: 10),
                        _buildStatusRow(userData['user_status']),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade800,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: Text(
                        'close'.tr,
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDialogHeader(Map<String, dynamic> data) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade900, Colors.blue.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 32,
              backgroundColor: Colors.blue.shade100,
              child: Icon(Icons.person, size: 40, color: Colors.blue.shade800),
            ),
          ),
          SizedBox(height: 10),
          Text(
            data['user_name'],
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'administrator'.tr,
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.getCard(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.blue.shade700, size: 20),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    color: Colors.grey.shade800,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusRow(int status) {
    bool isActive = status == 1;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.green.shade50 : Colors.red.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive ? Colors.green.shade200 : Colors.red.shade200,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isActive ? Icons.check_circle : Icons.cancel,
            color: isActive ? Colors.green : Colors.red,
            size: 18,
          ),
          SizedBox(width: 8),
          Text(
            isActive ? "active_account".tr : "inactive_account".tr,
            style: TextStyle(
              color: isActive ? Colors.green.shade800 : Colors.red.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
