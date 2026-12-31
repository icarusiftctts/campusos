import 'package:campus_os/features/attendance/data/models/subject_model.dart';
import 'package:flutter_test/flutter_test.dart';

Subject subject({required int attended, required int conducted}) => Subject(
      id: '1',
      name: 'Operating Systems',
      code: 'CSE301',
      attended: attended,
      conducted: conducted,
    );

void main() {
  test('percentage is zero before any class is held', () {
    expect(subject(attended: 0, conducted: 0).percentage, 0);
  });

  test('safe bunks keep attendance at or above 75%', () {
    final os = subject(attended: 27, conducted: 30);

    expect(os.safeBunks, 6);
    expect(27 / (30 + os.safeBunks), greaterThanOrEqualTo(0.75));
    expect(27 / (30 + os.safeBunks + 1), lessThan(0.75));
  });

  test('no safe bunks below 75%', () {
    expect(subject(attended: 14, conducted: 20).safeBunks, 0);
  });

  test('status follows the 75% and 85% thresholds', () {
    expect(subject(attended: 85, conducted: 100).status, AttendanceStatus.safe);
    expect(subject(attended: 75, conducted: 100).status, AttendanceStatus.warning);
    expect(subject(attended: 74, conducted: 100).status, AttendanceStatus.critical);
  });
}
