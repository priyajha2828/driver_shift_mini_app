import 'package:equatable/equatable.dart';

class ShiftState  extends Equatable{
  const ShiftState({
    this.isOnline = false,
    this.trips = 0,
    this.earnings = 0,
});

  final bool isOnline;
  final int trips;
  final int earnings;

  ShiftState copyWith ({bool? isOnline, int? trips, int? earnings}){
    return ShiftState(
      isOnline: isOnline ?? this.isOnline,
      trips: trips ?? this.trips,
      earnings: earnings ?? this.earnings,

    );
  }

  @override
  List<Object?> get props => [isOnline, trips,earnings];


}
