String _two(int n) => n.toString().padLeft(2, '0');

/// jj/mm/aaaa
String formatDate(DateTime date) {
  final d = date.toLocal();
  return '${_two(d.day)}/${_two(d.month)}/${d.year}';
}

/// jj/mm/aaaa - hh:mm
String formatDateTime(DateTime date) {
  final d = date.toLocal();
  return '${formatDate(d)} - ${_two(d.hour)}:${_two(d.minute)}';
}
