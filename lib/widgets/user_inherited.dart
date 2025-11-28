import 'package:flutter/material.dart';
import '../models/user.dart';

class UserInheritedWidget extends InheritedWidget {
  final User user;
  final void Function(User) updateUser;

  const UserInheritedWidget({
    Key? key,
    required this.user,
    required this.updateUser,
    required Widget child,
  }) : super(key: key, child: child);

  static UserInheritedWidget of(BuildContext context) {
    final UserInheritedWidget? result =
    context.dependOnInheritedWidgetOfExactType<UserInheritedWidget>();
    assert(result != null, 'No UserInheritedWidget found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(UserInheritedWidget oldWidget) {
    return oldWidget.user.name != user.name ||
        oldWidget.user.email != user.email ||
        oldWidget.user.phone != user.phone;
  }
}
