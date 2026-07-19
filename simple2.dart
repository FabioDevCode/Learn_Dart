void play(
  String prenom,
  String nom,
  int age,
  double taille,
  bool estDeveloppeur,
) {
  print("Je m'appelle $prenom $nom");
  print("J'ai $age ans.");
  print("Je mesure $taille m.");
  print("Développeur : $estDeveloppeur");
}

void main() {
  play("Fabio", "RAMOS LOPES", 33, 1.66, true);
}
