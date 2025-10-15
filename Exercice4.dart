// Classe mère Media
class Media {
  final String titre;

  Media(this.titre);

  void afficherType() {
    print("Ceci est un média générique.");
  }
}

// Classe Livre qui hérite de Media
class Livre extends Media {
  final String auteur;

  Livre(String titre, this.auteur) : super(titre);

  @override
  void afficherType() {
    print("Ceci est un Livre : $titre par $auteur.");
  }
}

// Classe Film qui hérite de Media
class Film extends Media {
  final int dureeMinutes;

  Film(String titre, this.dureeMinutes) : super(titre);

  @override
  void afficherType() {
    print("Ceci est un Film : $titre (${dureeMinutes} minutes).");
  }
}

void main() {
  // Création d'une liste de type List<Media>
  List<Media> catalogue = [];
  
  // Ajout d'instances de Livre et Film à la liste
  catalogue.add(Livre("Le Petit Prince", "Antoine de Saint-Exupéry"));
  catalogue.add(Film("Inception", 148));
  catalogue.add(Livre("1984", "George Orwell"));
  catalogue.add(Film("The Shawshank Redemption", 142));
  catalogue.add(Livre("L'Étranger", "Albert Camus"));
  
  // Parcours de la liste et appel de afficherType() pour chaque élément
  for (var media in catalogue) {
    media.afficherType();
  }
}