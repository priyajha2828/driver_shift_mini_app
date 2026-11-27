import 'package:driver_shift_app/resources/theme/app_theme.dart';
import 'package:driver_shift_app/screen/shift_dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/shift/shift_bloc.dart';

void main(){
  runApp(const DriverShiftApp());
}

class DriverShiftApp extends StatelessWidget {
  const DriverShiftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => ShiftBloc(),
      child: MaterialApp(
        title: 'Driver Shift',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const ShiftDashboardScreen(),
      ),
    );
  }
}
