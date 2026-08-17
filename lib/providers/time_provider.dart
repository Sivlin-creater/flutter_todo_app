import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

final timeProvider = StateProvider.autoDispose<TimeOfDay>((ref) {
  return TimeOfDay.now();
});