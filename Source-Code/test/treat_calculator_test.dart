import 'package:flutter_test/flutter_test.dart';
import 'package:train_tail/utils/treat_calculator.dart';

void main() {
  group('TreatBudget', () {
    test('computes 10% daily treat budget and per-session split', () {
      const budget = TreatBudget(
        dailyCaloriesKcal: 600,
        treatSharePercent: 10,
        kcalPerTreat: 4,
        sessionsPerDay: 3,
      );

      expect(budget.dailyTreatKcal, 60.0);
      expect(budget.mainMealKcal, 540.0);
      expect(budget.treatsPerDay, 15.0);
      expect(budget.treatsPerSession, 5.0);
    });

    test('supports custom treat share and treat size', () {
      const budget = TreatBudget(
        dailyCaloriesKcal: 800,
        treatSharePercent: 5,
        kcalPerTreat: 2,
        sessionsPerDay: 2,
      );

      expect(budget.dailyTreatKcal, 40.0);
      expect(budget.mainMealKcal, 760.0);
      expect(budget.treatsPerDay, 20.0);
      expect(budget.treatsPerSession, 10.0);
    });
  });

  group('formatTreatCount', () {
    test('omits decimals for whole numbers', () {
      expect(formatTreatCount(20.0), '20');
    });

    test('keeps one decimal for fractional treats', () {
      expect(formatTreatCount(7.5), '7.5');
    });
  });
}
