// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class ScrollZoomController extends ChangeNotifier {
//   final double minScale;
//   final double maxScale;
//   final double mouseZoomStep;
//   final double scrollMultiplier;
//   final double touchpadZoomSpeed = 0.1;

//   double _scale = 1.0;
//   bool _isCtrlPressed = false;

//   final ScrollController verticalController = ScrollController();
//   final ScrollController horizontalController = ScrollController();
//   final FocusNode focusNode = FocusNode();

//   ScrollZoomController({
//     this.minScale = 0.5,
//     this.maxScale = 2.0, // کمی زوم بیشتر برای راحتی
//     this.mouseZoomStep = 0.1,
//     this.scrollMultiplier = 1.5, // کمی سریعتر برای حس بهتر
//   });

//   double get scale => _scale;

//   @override
//   void dispose() {
//     verticalController.dispose();
//     horizontalController.dispose();
//     focusNode.dispose();
//     super.dispose();
//   }

//   bool handleKeyEvent(KeyEvent event) {
//     if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
//         event.logicalKey == LogicalKeyboardKey.controlRight) {
//       if (event is KeyDownEvent) {
//         _isCtrlPressed = true;
//       } else if (event is KeyUpEvent) {
//         _isCtrlPressed = false;
//       }
//       return false;
//     }

//     if (_isCtrlPressed &&
//         event is KeyDownEvent &&
//         event.logicalKey == LogicalKeyboardKey.digit0) {
//       resetZoom();
//       return true;
//     }
//     return false;
//   }

//   void handlePointerSignal(PointerSignalEvent event) {
//     if (event is PointerScrollEvent) {
//       if (_isCtrlPressed) {
//         double newScale = _scale;
//         if (event.scrollDelta.dy > 0) {
//           newScale -= mouseZoomStep;
//         } else {
//           newScale += mouseZoomStep;
//         }
//         _updateScale(newScale);
//       } else {
//         // اسکرول دقیق بدون اینرسی اضافه
//         _performScroll(event.scrollDelta.dx, event.scrollDelta.dy);
//       }
//     }
//   }

//   void handlePanZoomUpdate(PointerPanZoomUpdateEvent event) {
//     // زوم پینچ (تاچ پد)
//     if (event.scale != 1.0) {
//       double zoomDelta = (event.scale - 1.0) * touchpadZoomSpeed;
//       _updateScale(_scale * (1.0 + zoomDelta));
//     }
    
//     // پن (حرکت با دو انگشت)
//     // حساسیت را تنظیم کردیم تا لرزش نداشته باشد
//     if (event.panDelta.distance > 0.5) {
//        _performScroll(-event.panDelta.dx, -event.panDelta.dy);
//     }
//   }

//   void _updateScale(double newScale) {
//     final clamped = newScale.clamp(minScale, maxScale);
//     if (clamped != _scale) {
//       _scale = clamped;
//       notifyListeners();
//     }
//   }

//   void _performScroll(double dx, double dy) {
//     // استفاده از jumpTo برای حذف حالت شناوری (Inertia)
//     // این باعث می‌شود به محض توقف دست، اسکرول متوقف شود
//     if (dy != 0 && verticalController.hasClients) {
//       final newPos = verticalController.offset + (dy * scrollMultiplier);
//       verticalController.jumpTo(
//         newPos.clamp(0.0, verticalController.position.maxScrollExtent),
//       );
//     }
//     if (dx != 0 && horizontalController.hasClients) {
//       final newPos = horizontalController.offset + (dx * scrollMultiplier);
//       horizontalController.jumpTo(
//         newPos.clamp(0.0, horizontalController.position.maxScrollExtent),
//       );
//     }
//   }

//   void resetZoom() {
//     _scale = 1.0;
//     notifyListeners();
//   }

//   Widget wrapWithListeners({required Widget child}) {
//     return Focus(
//       focusNode: focusNode,
//       onKeyEvent: (node, event) {
//         handleKeyEvent(event);
//         return KeyEventResult.ignored;
//       },
//       child: Listener(
//         onPointerSignal: handlePointerSignal,
//         onPointerPanZoomUpdate: handlePanZoomUpdate,
//         onPointerHover: (_) {
//           if (!focusNode.hasFocus) focusNode.requestFocus();
//         },
//         behavior: HitTestBehavior.translucent,
//         child: child,
//       ),
//     );
//   }
// }