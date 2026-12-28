import 'dart:math';

double calculateIdealDistance(double objectHeightCm) {
  if (!objectHeightCm.isFinite || objectHeightCm <= 0) {
    throw ArgumentError.value(objectHeightCm, 'objectHeightCm');
  }
  final heightInMeters = objectHeightCm / 100;
  final radians = 65.0 * (pi / 180);
  final distanceAtTarget = heightInMeters / (2 * tan(radians / 2) * 0.7);
  return distanceAtTarget + 0.3;
}
