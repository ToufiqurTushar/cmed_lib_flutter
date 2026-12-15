import 'package:flutter/widgets.dart';

/// UI-only marker. When a survey is built with `greyOutFields: true`, the answer
/// controls below this widget render in grey to show they are not clickable.
class GreyOutScope extends InheritedWidget {
  const GreyOutScope({super.key, required super.child});

  static bool isOn(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<GreyOutScope>() != null;

  @override
  bool updateShouldNotify(GreyOutScope oldWidget) => false;
}
