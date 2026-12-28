import 'dart:math';
import 'framing.dart';

void main() {
  for (final (cm, expected, percent) in [
    (70.0, 1.085, 50.6),
    (140.0, 1.870, 58.8),
  ]) {
    final distance = calculateIdealDistance(cm);
    final frameHeight = 2 * distance * tan(65 * pi / 360);
    final actual = cm / frameHeight;
    if ((distance - expected).abs() > 0.0006 ||
        (actual - percent).abs() > 0.05) {
      throw StateError('Unexpected distance or coverage');
    }
    print('${cm}cm  ${distance.toStringAsFixed(3)}m  ${actual.toStringAsFixed(1)}%');
  }

  for (final invalid in [0.0, -70.0, double.nan, double.infinity]) {
    try {
      calculateIdealDistance(invalid);
    } on ArgumentError {
      continue;
    }
    throw StateError('Invalid height was accepted');
  }
}
