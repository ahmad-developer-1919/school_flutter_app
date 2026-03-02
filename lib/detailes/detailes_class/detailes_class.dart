import 'package:get/get_utils/src/extensions/export.dart';

Map<int, String> get classes => {
  1: 'class_1'.tr,
  2: 'class_2'.tr,
  3: 'class_3'.tr,
  4: 'class_4'.tr,
  5: 'class_5'.tr,
  6: 'class_6'.tr,
  7: 'class_7'.tr,
  8: 'class_8'.tr,
  9: 'class_9'.tr,
  10: 'class_10'.tr,
  11: 'class_11'.tr,
  12: 'class_12'.tr,
};

class ClassesItem {
  int? id;
  int className;
  int year;
  bool isEditing = false;
  ClassesItem({this.className = 1, this.id, required this.year});
}
