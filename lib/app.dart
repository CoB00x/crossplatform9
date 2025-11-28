import 'package:flutter/material.dart';
import 'shared/app_theme.dart';
import 'features/doctors/state/doctors_container.dart';
import 'features/appointments/state/appointments_container.dart';
import 'features/profile/state/profile_container.dart';
import 'user/user_model.dart';
import 'user/user_inherited.dart';
import 'di/get_it_setup.dart';
import 'user/user_service.dart';
import 'features/gallery/screens/medical_gallery_screen.dart';
import 'features/department/screens/department_screen.dart';
import 'features/doctors/screens/doctors_list_screen.dart';
import 'features/appointments/screens/appointments_list_screen.dart';
import 'features/profile/screens/profile_list_screen.dart';
import 'features/contacts/screens/contacts_screen.dart';
import 'main_navigation_screen.dart';


class MedicalCenterApp extends StatefulWidget {
  @override
  State<MedicalCenterApp> createState() => _MedicalCenterAppState();
}

class _MedicalCenterAppState extends State<MedicalCenterApp> {
  UserModel _user = UserModel();

  void _updateUser(UserModel newUser) {
    setState(() {
      _user = newUser;
    });
    getIt<UserService>().updateUser(newUser); // синхронизация с GetIt
  }

  @override
  Widget build(BuildContext context) {
    return UserInherited(
      user: _user,
      updateUser: _updateUser,
      child: MaterialApp(
        title: 'Медицинский Центр',
        theme: AppTheme.lightTheme,
        initialRoute: '/',
        debugShowCheckedModeBanner: false,
        routes: {
          '/': (context) => AppStateContainer(),
          '/doctors': (context) => const DoctorsContainer(
            child: AppointmentsContainer(
              child: ProfileContainer(
                child: DoctorsListScreen(),
              ),
            ),
          ),
          '/appointments': (context) => DoctorsContainer(
            child: AppointmentsContainer(
              child: ProfileContainer(
                child: AppointmentsListScreen(),
              ),
            ),
          ),
          '/gallery': (context) => DoctorsContainer(
            child: AppointmentsContainer(
              child: ProfileContainer(
                child: MedicalGalleryScreen(),
              ),
            ),
          ),
          '/profile': (context) => DoctorsContainer(
            child: AppointmentsContainer(
              child: ProfileContainer(
                child: ProfileScreen(),
              ),
            ),
          ),
          '/departments': (context) => DoctorsContainer(
            child: AppointmentsContainer(
              child: ProfileContainer(
                child: DepartmentScreen(),
              ),
            ),
          ),
          '/contacts': (context) => const DoctorsContainer(
            child: AppointmentsContainer(
              child: ProfileContainer(
                child: ContactsScreen(),
              ),
            ),
          ),
        },
      ),
    );
  }
}

class AppStateContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DoctorsContainer(
      child: AppointmentsContainer(
        child: ProfileContainer(
          child: MainNavigationScreen(),
        ),
      ),
    );
  }
}



