import 'package:flutter/material.dart';
import 'user_model.dart';

class UserInherited extends InheritedWidget {
  final UserModel user;
  final Function(UserModel) updateUser;

  const UserInherited({
    required super.child,
    required this.user,
    required this.updateUser,
    super.key,
  });

  static UserInherited of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<UserInherited>()!;
  }

  @override
  bool updateShouldNotify(UserInherited oldWidget) {
    return user != oldWidget.user;
  }
}


