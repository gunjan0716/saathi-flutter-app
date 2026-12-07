import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../data/models.dart';
import '../l10n/strings.dart';

/// Single source of truth for the demo app. Uses only Flutter SDK classes
/// (ChangeNotifier + InheritedNotifier) so the project has no extra deps.
class AppState extends ChangeNotifier {
  Stage stage = Stage.language;
  Role role = Role.parent;
  String lang = 'en';
  bool largeText = false;
  String phone = '';

  final String parentName = 'Kamla Sharma';
  final int parentAge = 72;
  final String parentCity = 'Lucknow';
  final String familyName = 'Rahul';

  TimeOfDay checkInBy = const TimeOfDay(hour: 10, minute: 0);
  DateTime? lastCheckIn;
  String? mood;

  final List<Medicine> medicines = MockData.medicines();
  final List<Activity> activity = MockData.activity();
  final List<Booking> bookings = [];

  String t(String key) => S.of(lang, key);

  // ---- navigation / settings ----
  void setStage(Stage s) {
    stage = s;
    notifyListeners();
  }

  void setRole(Role r) {
    role = r;
    notifyListeners();
  }

  void setLang(String l) {
    lang = l;
    notifyListeners();
  }

  void toggleLargeText() {
    largeText = !largeText;
    notifyListeners();
  }

  void setCheckInBy(TimeOfDay time) {
    checkInBy = time;
    notifyListeners();
  }

  void login(String mobile) {
    phone = mobile;
    stage = Stage.home;
    notifyListeners();
  }

  void logout() {
    stage = Stage.role;
    phone = '';
    notifyListeners();
  }

  // ---- parent actions ----
  void checkIn() {
    lastCheckIn = DateTime.now();
    _log('actCheckIn', Icons.favorite_rounded);
  }

  void setMood(String key) {
    mood = key;
    _log('actMood', Icons.emoji_emotions_rounded, extra: t(key));
  }

  void toggleMedicine(Medicine m) {
    m.taken = !m.taken;
    if (m.taken) {
      _log('actMed', Icons.medication_rounded, extra: m.name);
    } else {
      notifyListeners();
    }
  }

  void addMedicine(Medicine m) {
    medicines
      ..add(m)
      ..sort((a, b) => (a.time.hour * 60 + a.time.minute)
          .compareTo(b.time.hour * 60 + b.time.minute));
    _log('actMedAdded', Icons.add_circle_rounded, extra: m.name);
  }

  void sendSos() => _log('actSos', Icons.sos_rounded);

  void book(Helper h, String when) {
    bookings.insert(0, Booking(helper: h, when: when));
    _log('actBooking', Icons.volunteer_activism_rounded,
        extra: '${h.name} • $when');
  }

  void _log(String key, IconData icon, {String extra = ''}) {
    activity.insert(0, Activity(DateTime.now(), key, icon, extra: extra));
    notifyListeners();
  }

  // ---- derived ----
  CheckInStatus get status {
    final now = DateTime.now();
    final last = lastCheckIn;
    if (last != null &&
        last.year == now.year &&
        last.month == now.month &&
        last.day == now.day) {
      return CheckInStatus.ok;
    }
    final deadline = DateTime(
        now.year, now.month, now.day, checkInBy.hour, checkInBy.minute);
    return now.isAfter(deadline) ? CheckInStatus.missed : CheckInStatus.pending;
  }

  int get takenCount => medicines.where((m) => m.taken).length;

  int get todayAdherence => medicines.isEmpty
      ? 100
      : (takenCount * 100 / medicines.length).round();

  /// 7 values, oldest first, last one is today.
  List<int> get week => [...MockData.pastWeekAdherence, todayAdherence];
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
      : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
