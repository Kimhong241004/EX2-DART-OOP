class CustomDuration {
  final int _milliseconds;

  const CustomDuration._(this._milliseconds);

  factory CustomDuration.fromHours(int hours) {
    if (hours < 0) throw Exception('Duration cannot be negative');
    return CustomDuration._(hours * 60 * 60 * 1000);
  }

  factory CustomDuration.fromMinutes(int minutes) {
    if (minutes < 0) throw Exception('Duration cannot be negative');
    return CustomDuration._(minutes * 60 * 1000);
  }

  factory CustomDuration.fromSeconds(int seconds) {
    if (seconds < 0) throw Exception('Duration cannot be negative');
    return CustomDuration._(seconds * 1000);
  }

  bool operator >(CustomDuration other) => _milliseconds > other._milliseconds;

  CustomDuration operator +(CustomDuration other) =>
      CustomDuration._(_milliseconds + other._milliseconds);

  CustomDuration operator -(CustomDuration other) {
    if (_milliseconds < other._milliseconds) {
      throw Exception('Resulting duration cannot be negative');
    }
    return CustomDuration._(_milliseconds - other._milliseconds);
  }

  @override
  String toString() {
    int totalSeconds = (_milliseconds / 1000).round();
    int hours = totalSeconds ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;
    int seconds = totalSeconds % 60;
    return '$hours hours, $minutes minutes, $seconds seconds';
  }
}

void main() {
  CustomDuration duration1 = CustomDuration.fromHours(3);
  CustomDuration duration2 = CustomDuration.fromMinutes(45);

  print(duration1 + duration2);
  print(duration1 > duration2);

  try {
    print(duration2 - duration1);
  } catch (e) {
    print(e);
  }
}
