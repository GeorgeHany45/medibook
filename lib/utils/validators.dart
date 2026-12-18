import 'package:medibook/variant.dart';


   String? validatePatientName(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Enter the patient name';
    }
    return null;
  }

   String? validatePhone(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Enter a phone number';
    }
    final phone = v.trim();
    if (!RegExp(r'^\d{11}$').hasMatch(phone)) {
      return 'Phone must be 11 digits';
    }
    if (!phone.startsWith(Variant.phonePrefix)) {
      return 'Phone must start with ${Variant.phonePrefix}';
    }
    return null;
  }

   String? validateDate(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Choose a date';
    }
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(v.trim())) {
      return 'Invalid date format';
    }
    return null;
  }

   String? validateTime(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Choose a time';
    }
    if (!RegExp(r'^([01]\d|2[0-3]):[0-5]\d$').hasMatch(v.trim())) {
      return 'Invalid time format';
    }
    return null;
  }
