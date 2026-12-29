/// Indian digit grouping: 9999999.99 -> ₹99,99,999.99
String formatInr(double value) {
  final parts = value.abs().toStringAsFixed(2).split('.');
  var whole = parts[0];
  if (whole.length > 3) {
    final head = whole
        .substring(0, whole.length - 3)
        .replaceAllMapped(RegExp(r'\B(?=(\d{2})+$)'), (_) => ',');
    whole = '$head,${whole.substring(whole.length - 3)}';
  }
  return '${value < 0 ? '-' : ''}₹$whole.${parts[1]}';
}

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';
