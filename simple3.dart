void afficherAgeDans(int age) {
  final ageFuture = age + 10;

  print("Aujourd'hui tu as $age ans.");
  print("Dans 10 ans tu auras $ageFuture ans.");
}

void main() {
  afficherAgeDans(33);
}
