import 'package:stego_hr/store.dart';

extension OfficeHoursFixture on HrStore {
  /// The demo company (Stegoland) is open daily from 09:30. Many rules are
  /// easier to check against a company with office hours that closes on
  /// Friday, so these tests switch the seeded data to 09:00–18:00, Friday off.
  HrStore withOfficeHours() {
    settings
      ..weekendDays = [DateTime.friday]
      ..startTime = '09:00'
      ..endTime = '18:00';
    return this;
  }
}
