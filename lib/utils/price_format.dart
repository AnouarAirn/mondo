/// Met un nombre au format du prototype : 10528 -> "10 528".
/// Avec des cents : 9475.2 -> "9 475,20".
String formatNumber(double value) {
  final hasCents = value.roundToDouble() != value;
  final parts = value.toStringAsFixed(hasCents ? 2 : 0).split('.');
  final whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ' ',
  );
  return hasCents ? '$whole,${parts[1]}' : whole;
}
