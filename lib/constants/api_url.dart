class ApiUrl {
  static const String baseUrl = 'https://sta.padukuhan.net/api';

  // Device
  static String registerDevice = '$baseUrl/device/register';
  static String pingDevice = '$baseUrl/device/ping';

  // Devotion

  static String todayDevotion = '$baseUrl/devotion/today';
  static String devotions = '$baseUrl/devotions';
  static String devotionByDate(String date) => '$baseUrl/devotion/$date';
}
