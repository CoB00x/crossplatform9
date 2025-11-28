import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../state/profile_cubit.dart';

class ProfileScreen extends StatelessWidget {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ProfileCubit>().state;

    nameController.text = state.name;
    emailController.text = state.email;
    phoneController.text = state.phone;

    return Scaffold(
      appBar: AppBar(title: Text("Профиль")),
      body: Column(
        children: [
          TextField(controller: nameController, decoration: InputDecoration(labelText: "Имя")),
          TextField(controller: emailController, decoration: InputDecoration(labelText: "Email")),
          TextField(controller: phoneController, decoration: InputDecoration(labelText: "Телефон")),

          ElevatedButton(
            onPressed: () {
              context.read<ProfileCubit>().updateUser(
                name: nameController.text,
                email: emailController.text,
                phone: phoneController.text,
              );
            },
            child: Text("Сохранить"),
          )
        ],
      ),
    );
  }
}
