import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'di/get_it_setup.dart';
import 'features/profile/state/profile_cubit.dart';
import 'app.dart';

void main() {
  setupLocator();

  runApp(
    BlocProvider(
      create: (_) => ProfileCubit(),
      child: MedicalCenterApp(),
    ),
  );
}

