import 'dart:math'; // Pour utiliser sqrt()

class Point {
  double x;
  double y;

  // Constructeur
  Point(this.x, this.y);

  // Méthode pour déplacer le point
  void move(double dx, double dy) {
    double ancienx = x;
    double ancieny = y;
    x += dx;
    y += dy;
    print('Point déplacé de ($ancienx, $ancieny) vers ($x, $y) - Déplacement: ($dx, $dy)');
  }

  // Méthode pour afficher les coordonnées
  void display() {
    print('Coordonnées du point: (x: $x, y: $y)');
  }

  // Méthode pour calculer la distance depuis l’origine
  double distanceFromOrigin() {
    return sqrt(x * x + y * y);
  }
}

// Fonction principale
void main() {
  var pt = Point(2, 5);
  pt.display();
  pt.move(-2, 4);
  pt.display();
  print('Distance depuis l\'origine: ${pt.distanceFromOrigin().toStringAsFixed(2)}');
}