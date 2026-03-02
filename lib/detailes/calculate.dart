import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:school/theme/app_theme.dart';
import 'package:window_manager/window_manager.dart';
import 'package:desktop_multi_window/desktop_multi_window.dart';

WindowController? _calculator;
void showCalculator(BuildContext context) async {
  if (_calculator != null) {
    try {
      await _calculator?.close();
      _calculator = null;
      return;
    } catch (e) {
      null;
    }
  }

  _calculator = await DesktopMultiWindow.createWindow(
    jsonEncode({'name': 'premium_calc'}),
  );
}

class Calculator extends StatefulWidget {
  final int windowId;
  const Calculator({super.key, required this.windowId});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String display = '0';
  String _tempResult = '';
  String _operator = '';
  double _num1 = 0;
  bool _startNewInput = false;

  void onBtnPress(String btnText) {
    if (btnText == 'C') {
      _clear();
    } else if (_operator == '' &&
        (btnText == '+' ||
            btnText == '-' ||
            btnText == '×' ||
            btnText == '÷')) {
      _setOperator(btnText);
    } else if (btnText == '=' ||
        (btnText == '+' ||
            btnText == '-' ||
            btnText == '×' ||
            btnText == '÷')) {
      _calculate(btnText);
    } else {
      _addDigit(btnText);
    }
  }

  void _clear() {
    setState(() {
      display = '0';
      _tempResult = '';
      _operator = '';
      _num1 = 0;
    });
  }

  void _addDigit(String digit) {
    setState(() {
      if (display == '0' || _startNewInput) {
        display = digit;
        _startNewInput = false;
      } else {
        if (display.length < 10) {
          display += digit;
        }
      }
    });
  }

  void _setOperator(String op) {
    setState(() {
      _num1 = double.tryParse(display) ?? 0;
      _operator = op;
      _tempResult = display;
      _startNewInput = true;
    });
  }

  void _calculate(String operator) {
    if (_operator.isEmpty) return;
    double num2 = double.tryParse(display) ?? 0;
    double result = 0;

    switch (_operator) {
      case '+':
        result = _num1 + num2;
        break;
      case '-':
        result = _num1 - num2;
        break;
      case '×':
        result = _num1 * num2;
        break;
      case '÷':
        result = num2 != 0 ? _num1 / num2 : 0;
        break;
    }

    setState(() {
      display = result
          .toStringAsFixed(2)
          .replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), "");
      if (display.endsWith('.')) {
        display = display.substring(0, display.length - 1);
      }
      _startNewInput = true;
      _operator = '';
      if (operator != '=') {
        _setOperator(operator);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      calculateWindow();
    });
  }

  void calculateWindow() async {
    try {
      await windowManager.ensureInitialized();
      await windowManager.setAsFrameless();
      await windowManager.setHasShadow(false);
      await windowManager.setBackgroundColor(Colors.transparent);
      final currentWindow = WindowController.fromWindowId(widget.windowId);
      WindowOptions windowOptions = WindowOptions(
        size: Size(260, 460),
        center: true,
        backgroundColor: Colors.transparent,
        skipTaskbar: false,
        titleBarStyle: TitleBarStyle.hidden,
        title: "Calculator",
        maximumSize: Size(260, 460),
        minimumSize: Size(50, 200),
      );

      windowManager.waitUntilReadyToShow(windowOptions, () async {
        await currentWindow.center();
        await currentWindow.show();
        await windowManager.focus();
      });
    } catch (e) {
      print("Error initializing calculator window:");
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: GestureDetector(
        onPanStart: (details) async {
          await windowManager.startDragging();
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Material(
            color: Colors.transparent,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOutBack,
              width: 260,
              height: 460,
              decoration: isDark
                  ? AppTheme.getPremiumCardDecoration(context)
                  : AppTheme.getPremiumCardDecoration(context).copyWith(
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.5),
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: _buildFullCalculator(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFullCalculator() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  print("object");
                  _calculator = null;

                  WindowController.fromWindowId(widget.windowId).close();
                },
                child: const Icon(
                  Icons.close,
                  color: Colors.redAccent,
                  size: 20,
                ),
              ),
              InkWell(
                onTap: () async {
                  await windowManager.minimize();
                },
                child: const Icon(Icons.remove, color: Colors.amber, size: 20),
              ),
            ],
          ),
        ),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          alignment: Alignment.centerLeft,
          decoration: AppTheme.getPremiumCardDecoration(context).copyWith(
            border: Border.all(color: Colors.transparent),
            borderRadius: BorderRadius.zero,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _tempResult.isEmpty ? '' : '$_tempResult $_operator',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 5),
              FittedBox(
                child: Text(
                  display,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
            ],
          ),
        ),

        const Divider(height: 0, color: Colors.white),

        Expanded(
          child: GridView.count(
            crossAxisCount: 4,
            padding: const EdgeInsets.all(12),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildBtn(
                'C',
                color: Colors.redAccent.withValues(alpha: 0.2),
                textColor: Colors.redAccent,
                isNumber: false,
              ),
              _buildBtn('÷', isOp: true, isNumber: false),
              _buildBtn('×', isOp: true, isNumber: false),

              _buildBtn(
                '⌫',
                func: () {
                  if (display.length > 1) {
                    setState(
                      () => display = display.substring(0, display.length - 1),
                    );
                  } else {
                    _clear();
                  }
                },
                isNumber: false,
              ),

              _buildBtn('1'),
              _buildBtn('2'),
              _buildBtn('3'),
              _buildBtn('+', isOp: true, isNumber: false),

              _buildBtn('4'),
              _buildBtn('5'),
              _buildBtn('6'),
              _buildBtn('-', isOp: true, isNumber: false),
              _buildBtn('7'),

              _buildBtn('8'),
              _buildBtn('9'),
              _buildBtn(
                '=',
                color: Colors.greenAccent.withValues(alpha: 0.8),
                textColor: Colors.black,
                flex: 3,
              ),
              _buildBtn('0'),
              _buildBtn('.'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBtn(
    String text, {
    Color? color,
    Color textColor = Colors.white,
    bool isOp = false,
    Function()? func,
    int flex = 1,
    bool isNumber = true,
  }) {
    final bg =
        color ?? (isOp ? Colors.blueAccent.withValues(alpha: 0.3) : null);
    final txtCol = isOp ? Colors.blueAccent : textColor;

    return GestureDetector(
      onTap: func ?? () => onBtnPress(text),
      child: Container(
        decoration: isNumber
            ? AppTheme.getPremiumCardDecoration(context).copyWith(
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.05),
                  width: 1,
                ),
              )
            : BoxDecoration(
                color: func != null
                    ? Colors.amberAccent.withValues(alpha: 0.5)
                    : bg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withValues(alpha: isOp ? 0.3 : 0.05),
                  width: 1,
                ),
              ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            color: txtCol,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
