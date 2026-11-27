import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:driver_shift_app/bloc/shift/shift_event.dart';
import 'package:driver_shift_app/bloc/shift/shift_state.dart';

class ShiftBloc extends Bloc<ShiftEvent, ShiftState> {
  static const int farePerRide = 250;

  ShiftBloc() : super(const ShiftState()) {
    on<DutyToggled>((event, emit) {
      emit(state.copyWith(isOnline: !state.isOnline));
    });

    on<RideCompleted>((event, emit) {
      if (!state.isOnline) return;
      emit(state.copyWith(
        trips: state.trips + 1,
        earnings: state.earnings + 250,
      ));
    });

    on<ShiftReset>((event, emit) {
      emit(state.copyWith(trips: 0, earnings: 0));
    });
  }
}