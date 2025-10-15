// Classe abstraite Forme
abstract class Forme {
  // Méthode abstraite sans corps
  double calculerAire();
  
  // Méthode concrète avec implémentation
  void afficherMessage() {
    print("Calcul de l'aire...");
  }
}

// Classe Cercle qui hérite de Forme
class Cercle extends Forme {
  final double rayon;
  
  Cercle(this.rayon);
  
  @override
  double calculerAire() {
    return 3.14159 * rayon * rayon;
  }
}

// Classe Rectangle qui hérite de Forme
class Rectangle extends Forme {
  final double longueur;
  final double largeur;
  
  Rectangle(this.longueur, this.largeur);
  
  @override
  double calculerAire() {
    return longueur * largeur;
  }
}

void main() {
  // Création d'instances de Cercle et Rectangle
  Cercle cercle = Cercle(5.0);
  Rectangle rectangle = Rectangle(4.0, 6.0);
  
  // Test pour le cercle
  print("=== CERCLE ===");
  cercle.afficherMessage();
  double aireCercle = cercle.calculerAire();
  print("Aire du cercle (rayon = ${cercle.rayon}): ${aireCercle.toStringAsFixed(2)}");
  
  print("\n=== RECTANGLE ===");
  // Test pour le rectangle
  rectangle.afficherMessage();
  double aireRectangle = rectangle.calculerAire();
  print("Aire du rectangle (longueur = ${rectangle.longueur}, largeur = ${rectangle.largeur}): $aireRectangle");
  
  // Test avec d'autres formes
  print("\n=== AUTRES FORMES ===");
  Cercle petitCercle = Cercle(2.5);
  Rectangle grandRectangle = Rectangle(10.0, 3.5);
  
  petitCercle.afficherMessage();
  print("Aire du petit cercle: ${petitCercle.calculerAire().toStringAsFixed(2)}");
  
  grandRectangle.afficherMessage();
  print("Aire du grand rectangle: ${grandRectangle.calculerAire()}");
}