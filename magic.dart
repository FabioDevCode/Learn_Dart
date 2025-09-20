import 'dart:io';
import 'dart:math';

const int MIN = 1;
const int MAX = 10;

void play() {
  int nombreDeVie = 4;
  int nombreMagique = Random().nextInt(MAX - MIN + 1) + MIN;

  while (nombreDeVie > 0) {
    print('');
    stdout.write(
      "Devinez le nombre magique, entre $MIN et $MAX (il vous reste $nombreDeVie vies) : ",
    );

    String? resp = stdin.readLineSync();

    if (resp == null) {
      print("ERREUR: Vous devez écrire un nombre.");
      continue;
    }

    int? res = int.tryParse(resp);

    if (res == null) {
      print("ERREUR: Vous devez écrire un nombre.");
      continue;
    }

    if (res < MIN || res > MAX) {
      print("ERREUR: Vous devez rentrer un nombre entre $MIN et $MAX.");
    } else {
      if (res < nombreMagique) {
        print("Le nombre magique est plus grand");
      } else if (res > nombreMagique) {
        print("Le nombre magique est plus petit");
      } else {
        print("BRAVO ! Vous avez trouvé le nombre magique 🎉");
        return;
      }
      nombreDeVie -= 1;
    }
  }

  if (nombreDeVie == 0) {
    print('');
    print("Désolé, vous avez perdu, le nombre magique était : $nombreMagique");
  }
}

void main() {
  play();
}
