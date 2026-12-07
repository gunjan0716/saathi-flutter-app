import 'package:flutter/material.dart';

enum Role { parent, family }

enum Stage { language, onboarding, role, login, home }

enum CheckInStatus { ok, pending, missed }

enum Slot { morning, afternoon, night }

class Medicine {
  Medicine({
    required this.name,
    required this.dose,
    required this.time,
    this.taken = false,
  });

  final String name;
  final String dose;
  final TimeOfDay time;
  bool taken;

  Slot get slot => time.hour < 12
      ? Slot.morning
      : (time.hour < 17 ? Slot.afternoon : Slot.night);
}

class Helper {
  const Helper({
    required this.name,
    required this.serviceKey,
    required this.rating,
    required this.visits,
    required this.distanceKm,
    required this.pricePerHour,
    required this.languages,
    this.verified = true,
  });

  final String name;
  final String serviceKey;
  final double rating;
  final int visits;
  final double distanceKm;
  final int pricePerHour;
  final List<String> languages;
  final bool verified;

  String get initials =>
      name.split(' ').where((p) => p.isNotEmpty).take(2).map((p) => p[0]).join();
}

class Activity {
  Activity(this.time, this.key, this.icon, {this.extra = ''});

  final DateTime time;
  final String key;
  final IconData icon;
  final String extra;
}

class Booking {
  Booking({required this.helper, required this.when});

  final Helper helper;
  final String when;
}

class EmergencyContact {
  const EmergencyContact(this.name, this.relation, this.phone, this.icon);

  final String name;
  final String relation;
  final String phone;
  final IconData icon;
}
