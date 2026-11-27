import 'package:equatable/equatable.dart';

sealed class ShiftEvent extends Equatable{
  const ShiftEvent();

  @override
  List<Object?> get props => [];

}
class DutyToggled extends ShiftEvent{
  const DutyToggled();
}

class RideCompleted extends ShiftEvent{
  const RideCompleted();
}
class ShiftReset extends ShiftEvent{
  const ShiftReset();
}




