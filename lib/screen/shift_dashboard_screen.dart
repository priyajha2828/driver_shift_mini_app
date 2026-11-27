import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/shift/shift_bloc.dart';
import '../bloc/shift/shift_state.dart';
import '../resources/button/custom_button.dart';
import '../resources/card/custom_card.dart';

class ShiftDashboardScreen extends StatelessWidget {
  const ShiftDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShiftBloc, ShiftState>(
      // Only show a SnackBar when the duty status actually changes.
      listenWhen: (previous, current) =>
      previous.isOnline != current.isOnline,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                state.isOnline ? 'You are now online!' : 'You are now offline.',
              ),
              showCloseIcon: true,
            ),
          );
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Shift Dashboard',
                style: TextStyle(fontWeight: FontWeight.w600)),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 16),
                child: CircleAvatar(
                  backgroundColor: Color(0xFF004D6B),
                  child: Icon(Icons.person_outline, color: Colors.white),
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      state.isOnline ? '● SHIFT ON-DUTY' : '● SHIFT OFF-DUTY',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, letterSpacing: 1),
                    ),
                    SizedBox(width: 8),
                    const Chip(
                      label: Text(' Swift Dzire '),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                StatusCard(isOnline: state.isOnline),
                const SizedBox(height: 16),
                DutyToggleButton(isOnline: state.isOnline),
                const SizedBox(height: 16),
                EarningsCard(
                  isOnline: state.isOnline,
                  trips: state.trips,
                  earnings: state.earnings,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}