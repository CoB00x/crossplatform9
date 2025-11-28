import 'package:flutter/material.dart';
import '../../../di/get_it_setup.dart';
import '../../../user/user_service.dart';

import '../models/doctor.dart';
import '../state/doctors_container.dart';
import '../widgets/doctor_tile.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../services/image_service.dart';

class DoctorsListScreen extends StatefulWidget {
  const DoctorsListScreen({super.key});

  @override
  _DoctorsListScreenState createState() => _DoctorsListScreenState();
}

class _DoctorsListScreenState extends State<DoctorsListScreen> {
  @override
  Widget build(BuildContext context) {
    final doctorsContainer = DoctorsContainer.of(context);

    final user = getIt<UserService>().user;

    return Scaffold(
      appBar: AppBar(
        title: Text('Врачи клиники (пациент: ${user.name})'),
      ),
      body: doctorsContainer.doctors.isEmpty
          ? const EmptyState(
        title: 'Нет врачей',
        message: 'Добавьте первого врача в клинику',
        icon: Icons.medical_services,
      )
          : ListView.builder(
        itemCount: doctorsContainer.doctors.length,
        itemBuilder: (context, index) {
          final doctor = doctorsContainer.doctors[index];
          return DoctorTile(
            doctor: doctor,
            onDelete: () => _showDeleteDialog(context, doctor),
          );
        },
      ),
    );
  }

}

void _showDeleteDialog(BuildContext context, Doctor doctor) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Удалить врача?'),
      content: Text('Вы уверены, что хотите удалить ${doctor.name}?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Отмена'),
        ),
        TextButton(
          onPressed: () {
            DoctorsContainer.of(context).removeDoctor(doctor.id);
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Врач удален'),
                backgroundColor: Colors.red,
              ),
            );
          },
          child: Text('Удалить', style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  );

  void _showDeleteDialog(BuildContext context, Doctor doctor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Удалить врача?'),
        content: Text('Вы уверены, что хотите удалить ${doctor.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Отмена'),
          ),
          TextButton(
            onPressed: () {
              DoctorsContainer.of(context).removeDoctor(doctor.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Врач удален'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: Text('Удалить', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  bottomNavigationBar: BottomNavigationBar(
    currentIndex: 0,
    onTap: (index) {
      switch (index) {
        case 0:
          Navigator.pushNamed(context, '/doctors');
          break;
        case 1:
          Navigator.pushNamed(context, '/appointments');
          break;
        case 2:
          Navigator.pushNamed(context, '/profile');
          break;
        case 3:
          Navigator.pushNamed(context, '/departments');
          break;
        case 4:
          Navigator.pushNamed(context, '/gallery');
          break;
        case 5:
          Navigator.pushNamed(context, '/contacts');
          break;
      }
    },
    type: BottomNavigationBarType.fixed,
    items: const [
      BottomNavigationBarItem(
        icon: Icon(Icons.person),
        label: 'Врачи',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.calendar_month),
        label: 'Записи',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.account_circle),
        label: 'Профиль',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.business),
        label: 'Отделения',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.photo_library),
        label: 'Галерея',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.phone),
        label: 'Контакты',
      ),
    ],
  );
}

