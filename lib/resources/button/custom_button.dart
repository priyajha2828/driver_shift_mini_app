import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/shift/shift_bloc.dart';
import '../../bloc/shift/shift_event.dart';
import '../theme/app_theme.dart';

class DutyToggleButton extends StatelessWidget {
  const DutyToggleButton({super.key, required this.isOnline});

  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor:
          isOnline ? AppTheme.offlineRed : AppTheme.onlineGreen,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        onPressed: () => context.read<ShiftBloc>().add(const DutyToggled()),
        icon: Icon(isOnline ? Icons.pause_circle_outline : Icons.bolt),
        label: Text(isOnline ? 'Go Offline' : 'Go Online'),
      ),
    );
  }
}