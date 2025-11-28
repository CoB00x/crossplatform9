import 'user_model.dart';

class UserService {
  UserModel user = UserModel();

  void updateUser(UserModel updated) {
    user = updated;
  }
}
