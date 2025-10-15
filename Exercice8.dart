// Classe Livre
class Livre {
  String titre;
  String auteur;
  int _pages; // Attribut privé
  static int totalLivres = 0; // Propriété statique pour compter les livres

  // Constructeur
  Livre(this.titre, this.auteur, [this._pages = 200]) {
    totalLivres++; // Incrémente le compteur à chaque création
  }

  // Getter pour l'attribut privé _pages
  int get pages => _pages;

  // Méthode pour afficher les informations
  void afficherInfos() {
    print("Titre: $titre, Auteur: $auteur, Pages: $_pages");
  }

  // Méthode statique pour afficher le nombre total de livres
  static void afficherTotalLivres() {
    print("Nombre total de livres créés: $totalLivres");
  }
}

// Classe Roman qui hérite de Livre
class Roman extends Livre {
  String genre;

  // Constructeur avec appel au constructeur parent
  Roman(String titre, String auteur, this.genre, [int pages = 200]) : super(titre, auteur, pages);

  // Méthode pour afficher les informations avec le genre
  void afficherInfosRoman() {
    print("Titre: $titre, Auteur: $auteur, Genre: $genre, Pages: $pages");
  }

  // Redéfinition de la méthode afficherInfos pour inclure le genre
  @override
  void afficherInfos() {
    print("Titre: $titre, Auteur: $auteur, Genre: $genre, Pages: $pages");
  }
}

void main() {
  print("=== CRÉATION DE LIVRES ===");
  
  // Création de plusieurs objets Livre
  Livre livre1 = Livre("Le Petit Prince", "Antoine de Saint-Exupéry", 96);
  Livre livre2 = Livre("1984", "George Orwell");
  Livre livre3 = Livre("L'Étranger", "Albert Camus", 185);

  // Affichage des informations des livres
  livre1.afficherInfos();
  livre2.afficherInfos();
  livre3.afficherInfos();

  // Affichage du nombre total de livres
  Livre.afficherTotalLivres();

  print("\n=== CRÉATION DE ROMANS ===");
  
  // Création de plusieurs objets Roman
  Roman roman1 = Roman("Le Parfum", "Patrick Süskind", "Historique", 304);
  Roman roman2 = Roman("Da Vinci Code", "Dan Brown", "Policier");
  Roman roman3 = Roman("Harry Potter", "J.K. Rowling", "Fantastique", 332);

  // Affichage des informations des romans avec les méthodes spécifiques
  roman1.afficherInfosRoman();
  roman2.afficherInfosRoman();
  roman3.afficherInfos();

  // Affichage du nombre total final de livres (incluant les romans)
  print("\n=== STATISTIQUES FINALES ===");
  Livre.afficherTotalLivres();

  // Test du getter pages
  print("\n=== TEST DU GETTER PAGES ===");
  print("Nombre de pages du livre 1: ${livre1.pages}");
  print("Nombre de pages du roman 1: ${roman1.pages}");
}