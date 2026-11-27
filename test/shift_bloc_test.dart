import 'package:bloc_test/bloc_test.dart';
import 'package:driver_shift_app/bloc/shift/shift_bloc.dart';
import 'package:driver_shift_app/bloc/shift/shift_event.dart';
import 'package:driver_shift_app/bloc/shift/shift_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ShiftBloc', () {
    blocTest<ShiftBloc, ShiftState>(
      'toggles online',
      build: ShiftBloc.new,
      act: (b) => b.add(const DutyToggled()),
      expect: () => [const ShiftState(isOnline: true)],
    );

    blocTest<ShiftBloc, ShiftState>(
      'ride completed adds 250 when online',
      build: ShiftBloc.new,
      seed: () => const ShiftState(isOnline: true),
      act: (b) => b
        ..add(const RideCompleted())
        ..add(const RideCompleted()),
      expect: () => [
        const ShiftState(isOnline: true, trips: 1, earnings: 250),
        const ShiftState(isOnline: true, trips: 2, earnings: 500),
      ],
    );

    blocTest<ShiftBloc, ShiftState>(
      'ride completed ignored when offline',
      build: ShiftBloc.new,
      act: (b) => b.add(const RideCompleted()),
      expect: () => <ShiftState>[],
    );

    blocTest<ShiftBloc, ShiftState>(
      'reset clears trips and earnings',
      build: ShiftBloc.new,
      seed: () => const ShiftState(isOnline: true, trips: 3, earnings: 750),
      act: (b) => b.add(const ShiftReset()),
      expect: () => [const ShiftState(isOnline: true)],
    );
  });
}