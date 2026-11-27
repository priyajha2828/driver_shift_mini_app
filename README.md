# Driver Shift App

I built this small Flutter app to simulate a driver's daily shift. I used BLoC to keep the UI and logic separate.

## What I Learned While Using BLoC

- BLoC keeps the UI clean. The screen only shows data, and the BLoC does the thinking.
- Events are like messages. For example, "Go Online" or "Ride Completed".
- State is the current data, like `isOnline`, `trips`, and `earnings`.
- When an event happens, the BLoC gives a new state, and the UI updates by itself.
- I used `BlocBuilder` and `BlocConsumer` to listen to state changes.
- I did not use `setState` for duty status or earnings.
- `copyWith` helped me update only one value without losing the others.
- `Equatable` helped compare states so the UI does not rebuild for no reason.
- Splitting files into event, state, and bloc made the code easier for me to read.

## Problems I Faced and How I Fixed Them

1. **Import inside a part file**
   - Problem: `shift_event.dart` had `part of` and also an `import`. Dart does not allow that.
   - What I did: I removed the import from the part file and made it a normal file with its own import.

2. **Dead code warning in copyWith**
   - Problem: `trips: trips ?? this.trips` looked like dead code because `trips` was not nullable.
   - What I did: I added `int? trips` to `copyWith` so it can be passed when needed.

3. **Missing package**
   - Problem: Tests used `bloc_test`, but it was not in `pubspec.yaml`.
   - What I did: I added `bloc_test` under dev_dependencies and ran `flutter pub get`.

4. **Old widget test**
   - Problem: The default test used `MyApp`, which does not exist in my project.
   - What I did: I changed it to use `DriverShiftApp` and made a simple smoke test.

5. **Missing static value**
   - Problem: The UI used `ShiftBloc.farePerRide`, but I had not defined it.
   - What I did: I added `static const int farePerRide = 250;` in `ShiftBloc`.

6. **Empty BLoC file**
   - Problem: `shift_bloc.dart` was empty at first, so nothing worked.
   - What I did: I implemented the BLoC with handlers for `DutyToggled`, `RideCompleted`, and `ShiftReset`.

## How My App Works

1. App starts offline with 0 trips and Rs. 0 earnings.
2. User taps "Go Online" -> state becomes online.
3. A SnackBar shows "You are now online!".
4. When online, "Simulate Ride Completed" adds 1 trip and Rs. 250.
5. When offline, the ride button is disabled.
6. "Reset Today's Shift" sets trips and earnings to 0 but keeps online status.

## How to Run

```bash
flutter pub get
flutter run
flutter test
flutter analyze
```

## My Folder Structure

```
lib/
  bloc/shift/        # My BLoC files
  resources/         # Cards, buttons, theme
  screen/            # Main screen
  main.dart          # App start
test/                # Tests
```

I wrote this README myself to explain what I learned and the problems I solved.