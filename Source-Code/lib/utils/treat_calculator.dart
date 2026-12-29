/// Pure, dependency-free training-treat budget calculations for Train Tail.
class TreatBudget {
  const TreatBudget({
    required this.dailyCaloriesKcal,
    required this.treatSharePercent,
    required this.kcalPerTreat,
    required this.sessionsPerDay,
  })  : assert(dailyCaloriesKcal > 0),
        assert(treatSharePercent >= 0 && treatSharePercent <= 100),
        assert(kcalPerTreat > 0),
        assert(sessionsPerDay > 0);

  final double dailyCaloriesKcal;
  final double treatSharePercent;
  final double kcalPerTreat;
  final int sessionsPerDay;

  double get dailyTreatKcal => dailyCaloriesKcal * treatSharePercent / 100;

  double get mainMealKcal => dailyCaloriesKcal - dailyTreatKcal;

  double get treatsPerDay => dailyTreatKcal / kcalPerTreat;

  double get treatsPerSession => treatsPerDay / sessionsPerDay;
}

/// Formats whole numbers without decimals and fractional treats to one decimal place.
String formatTreatCount(double value) {
  if (value == value.roundToDouble()) {
    return value.toStringAsFixed(0);
  }
  return value.toStringAsFixed(1);
}
