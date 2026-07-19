void tryExercice() {
  final notes = [12, 8, 17, 15, 5, 20];

  final notesSupTen = notes.where((note) => note >= 10).toList();
  print(notesSupTen);

  final moyenne = notes.fold(0, (total, note) => total + note) / notes.length;
  print(moyenne);

  final max = notes.reduce((a, b) => a > b ? a : b);
  print(max);

  final supTen = notes.every((note) => note >= 10);
  print(supTen);
}

void main() {
  tryExercice();
}
