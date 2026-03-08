import 'package:flutter/material.dart';

class AdminAuthScope extends InheritedWidget {
  const AdminAuthScope({
    super.key,
    required this.loggedIn,
    required super.child,
  });

  final ValueNotifier<bool> loggedIn;

  static AdminAuthScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AdminAuthScope>();
    assert(scope != null, 'AdminAuthScope not found');
    return scope!;
  }

  @override
  bool updateShouldNotify(AdminAuthScope oldWidget) =>
      oldWidget.loggedIn != loggedIn;
}
