import 'package:flutter/widgets.dart';

enum DeviceType { mobile, tablet, desktop }

DeviceType deviceOf(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  if (width < 640) return DeviceType.mobile;
  if (width < 1024) return DeviceType.tablet;
  return DeviceType.desktop;
}
