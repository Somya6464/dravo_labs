import 'package:intl/intl.dart';

class Formatter {
  static String dateFormat = 'd MMM yyyy';
  static String uiDateFormat = 'd MMM yyyy';
  static String uiTimeFormat = 'h:mm a';
  static String backendDateFormat = 'yyyy-MM-dd';
  static String backendTimeFormat = 'HH:mm:ss';

  static String formatToUiDate(String? date) {
    if (date == null || date.isEmpty) {
      return '';
    }
    DateFormat inputDateFormat = DateFormat(backendDateFormat);
    DateTime dateTime = inputDateFormat.parse(date);
    DateFormat outputDateFormat = DateFormat(uiDateFormat);
    String formattedDate = outputDateFormat.format(dateTime);
    return formattedDate;
  }

  static String formatToUiTime(String? inputTime) {
    if (inputTime == null || inputTime.isEmpty) {
      return '';
    }
    DateTime time = DateFormat(backendTimeFormat).parse(inputTime);
    String formattedTime = DateFormat(uiTimeFormat).format(time);
    return formattedTime;
  }
}
