class Tache {
  String description;
  static int nombreTotal = 0;
  
  Tache(this.description) {
    nombreTotal++;
    print("Tâche créée : '$description' (Total : $nombreTotal)");
  }
  
  // Méthode statique pour afficher le compteur
  static void afficherStatistiques() {
    print("\n=== STATISTIQUES DES TÂCHES ===");
    print("Nombre total de tâches créées : $nombreTotal");
  }
}

void main() {
  print("Début du programme\n");
  
  // Création de trois instances
  Tache tache1 = Tache("Faire les courses");
  Tache tache2 = Tache("Réviser pour l'examen");
  Tache tache3 = Tache("Nettoyer la maison");
  
  // Affichage du total en utilisant le nom de la classe
  print("\nTotal final : ${Tache.nombreTotal} tâches");
  
  // Utilisation de la méthode statique
  Tache.afficherStatistiques();
}