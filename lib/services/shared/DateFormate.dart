String _two(int n) => n.toString().padLeft(2, '0');

/// jj/mm/aaaa
String formatDate(DateTime date) {
  final d = date.toLocal();
  return '${_two(d.day)}/${_two(d.month)}/${d.year}';
}
