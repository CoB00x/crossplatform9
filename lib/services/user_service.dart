import '../models/user.dart';

class UserService {
  User? _user;

  void setUser(User user) => _user = user;

  User? get user => _user;
}