// Interface commune
abstract class Connectable {
  void connecter(String utilisateur);
  void deconnecter();
}

// Classe ServeurAPI implémentant Connectable
class ServeurAPI implements Connectable {
  @override
  void connecter(String utilisateur) {
    print("ServeurAPI : Connexion établie pour $utilisateur.");
  }

  @override
  void deconnecter() {
    print("ServeurAPI : Déconnexion du serveur API.");
  }
}

// Classe BaseDeDonnees implémentant Connectable
class BaseDeDonnees implements Connectable {
  @override
  void connecter(String utilisateur) {
    print("BaseDeDonnees : Connexion à la base établie pour $utilisateur.");
  }

  @override
  void deconnecter() {
    print("BaseDeDonnees : Connexion à la base fermée.");
  }
}

// Service supplémentaire pour démontrer l'extensibilité
class ServiceWeb implements Connectable {
  @override
  void connecter(String utilisateur) {
    print("ServiceWeb : Connexion HTTP établie pour $utilisateur.");
  }

  @override
  void deconnecter() {
    print("ServiceWeb : Session HTTP fermée.");
  }
}

void main() {
  // Création de plusieurs services
  ServeurAPI serveur = ServeurAPI();
  BaseDeDonnees baseDeDonnees = BaseDeDonnees();
  ServiceWeb serviceWeb = ServiceWeb();
  
  // Liste des services
  List<Connectable> services = [serveur, baseDeDonnees, serviceWeb];
  
  // Utilisateurs différents pour la démonstration
  List<String> utilisateurs = ["admin", "user123", "guest"];
  
  // Parcours avec différents utilisateurs
  for (int i = 0; i < services.length; i++) {
    services[i].connecter(utilisateurs[i]);
    services[i].deconnecter();
    print("---");
  }
}
