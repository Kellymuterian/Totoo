import 'package:flutter_test/flutter_test.dart';
import 'package:totoo/core/constants/age_group.dart';

void main() {
  group('AgeGroup', () {
    test('toddler has largest button scale', () {
      expect(AgeGroup.toddler.buttonScale, greaterThan(AgeGroup.older.buttonScale));
    });

    test('toddler hides labels', () {
      expect(AgeGroup.toddler.showLabels, false);
      expect(AgeGroup.early.showLabels, true);
      expect(AgeGroup.older.showLabels, true);
    });

    test('all values have a label', () {
      for (final group in AgeGroup.values) {
        expect(group.label, isNotEmpty);
      }
    });
  });
}
