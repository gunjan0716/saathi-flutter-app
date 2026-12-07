import 'package:flutter/material.dart';

import 'models.dart';

/// Demo data so every screen works offline. Replace with a backend later.
class MockData {
  static List<Medicine> medicines() => [
        Medicine(
            name: 'Metformin 500',
            dose: '1 tablet after breakfast',
            time: const TimeOfDay(hour: 8, minute: 30),
            taken: true),
        Medicine(
            name: 'Amlodipine 5',
            dose: '1 tablet (BP)',
            time: const TimeOfDay(hour: 9, minute: 0)),
        Medicine(
            name: 'Vitamin D3',
            dose: '1 capsule after lunch',
            time: const TimeOfDay(hour: 14, minute: 0)),
        Medicine(
            name: 'Atorvastatin 10',
            dose: '1 tablet before sleep',
            time: const TimeOfDay(hour: 21, minute: 30)),
      ];

  static List<Activity> activity() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return [
      Activity(today.add(const Duration(hours: 8, minutes: 34)), 'actMed',
          Icons.medication_rounded,
          extra: 'Metformin 500'),
      Activity(today.subtract(const Duration(hours: 2, minutes: 10)), 'actMed',
          Icons.medication_rounded,
          extra: 'Atorvastatin 10'),
      Activity(today.subtract(const Duration(hours: 14, minutes: 52)),
          'actCheckIn', Icons.favorite_rounded),
    ];
  }

  static const helpers = <Helper>[
    Helper(
        name: 'Ramesh Kumar',
        serviceKey: 'medPickup',
        rating: 4.8,
        visits: 212,
        distanceKm: 1.2,
        pricePerHour: 149,
        languages: ['Hindi', 'English']),
    Helper(
        name: 'Sunita Devi',
        serviceKey: 'companion',
        rating: 4.9,
        visits: 340,
        distanceKm: 0.8,
        pricePerHour: 199,
        languages: ['Hindi', 'Bhojpuri']),
    Helper(
        name: 'Anjali Nair',
        serviceKey: 'nurse',
        rating: 4.7,
        visits: 158,
        distanceKm: 2.5,
        pricePerHour: 399,
        languages: ['Malayalam', 'Hindi', 'English']),
    Helper(
        name: 'Mohammed Irfan',
        serviceKey: 'bankWork',
        rating: 4.6,
        visits: 97,
        distanceKm: 1.9,
        pricePerHour: 179,
        languages: ['Hindi', 'Urdu']),
    Helper(
        name: 'Priya Deshmukh',
        serviceKey: 'doctorVisit',
        rating: 4.9,
        visits: 263,
        distanceKm: 3.1,
        pricePerHour: 249,
        languages: ['Marathi', 'Hindi', 'English']),
    Helper(
        name: 'Gurpreet Singh',
        serviceKey: 'medPickup',
        rating: 4.5,
        visits: 74,
        distanceKm: 2.2,
        pricePerHour: 129,
        languages: ['Punjabi', 'Hindi']),
  ];

  static const serviceKeys = [
    'medPickup',
    'doctorVisit',
    'bankWork',
    'nurse',
    'companion',
  ];

  static const contacts = <EmergencyContact>[
    EmergencyContact('Rahul Sharma', 'Son • Bengaluru', '+91 98765 43210',
        Icons.family_restroom_rounded),
    EmergencyContact('Dr. A. Mehta', 'Family doctor', '+91 99887 76655',
        Icons.local_hospital_rounded),
    EmergencyContact('Ambulance', 'National emergency', '108',
        Icons.emergency_rounded),
    EmergencyContact('Emergency (Police/Fire)', 'ERSS', '112',
        Icons.local_police_rounded),
  ];

  /// Medicine adherence % for the previous 6 days (today is computed live).
  static const pastWeekAdherence = [100, 75, 100, 100, 50, 100];
}
