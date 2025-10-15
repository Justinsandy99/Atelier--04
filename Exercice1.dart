class Couleur {
  final int r;
  final int g;
  final int b;

  // Constructeur principal
  Couleur(this.r, this.g, this.b);

  // Constructeurs nommés pour les couleurs prédéfinies
  Couleur.rouge() : this(255, 0, 0);
  Couleur.vert() : this(0, 255, 0);
  Couleur.bleu() : this(0, 0, 255);

  // Méthode pour afficher les informations de couleur
  void afficherCouleur() {
    print('(R : $r, V : $g, B : $b)');
  }
}

void main() {
  // Création d'instances en utilisant les constructeurs nommés
  Couleur rouge = Couleur.rouge();
  Couleur vert = Couleur.vert();
  Couleur bleu = Couleur.bleu();

  // Affichage des informations des couleurs
  print('Couleur rouge :');
  rouge.afficherCouleur();

  print('Couleur vert :');
  vert.afficherCouleur();

  print('Couleur bleu :');
  bleu.afficherCouleur();

  // Test avec une couleur personnalisée
  Couleur maCouleur = Couleur(128, 64, 200);
  print('Ma couleur personnalisée :');
  maCouleur.afficherCouleur();
}