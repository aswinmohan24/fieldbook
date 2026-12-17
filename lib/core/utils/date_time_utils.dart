(DateTime, DateTime) localDayBounds(DateTime date) {
  final d = date.toLocal();
  return (
    DateTime(d.year, d.month, d.day),
    DateTime(d.year, d.month, d.day + 1),
  );
}
