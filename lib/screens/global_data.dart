Map<String, Set<int>> globalBookedSeats = {};

String generateKey(DateTime date, String time) {
  return '${date.year}-${date.month}-${date.day}_$time';
}
