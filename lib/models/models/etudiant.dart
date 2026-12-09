// Classe representant un etudiant .
class Etudiant {
  // Prenom, Nom, matricule, note sont des champ public et moyenne est prive grace au _
  String prenom;
  String nom;
  int matricule;
  double _moyenne = 0; 
  double note;

  // Constructeur argument positionnel
  // Etudiant(this.prenom, this.nom, this.matricule, this.note);
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  });

  // Version courte du getter (arrow function)
  // double get moyenne => _moyenne;

  // Getter pour de lire _moyenne depuis l'exterieur de la classe car c'est un champs prive
  double get moyenne {
    return _moyenne;
  }

  // Setter permet de modifier _moyenne avec controle de validite
  set moyenne(double x) {
    // On n'accepte que les valeurs entre 0 et 20
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else {
      // Valeur invalide sinom ( on previent au lieu d'affecter )
      print("La moyenne doit etre entre 0 et 20");
    }
  }

  // Redefinition de toString() pour un affichage lisible de l'objet
  @override
  String toString() {
    return "Matricule : $matricule $prenom $nom a $_moyenne de moyenne";
  }

  // Constructeur factory pouur  construit un Etudiant depuis une Map (ex. donnees JSON)
  factory Etudiant.fromMap(Map<String, dynamic> et) {
    return Etudiant(
      prenom: et["prenom"] as String,
      nom: et["nom"] as String,
      matricule: et["matricule"] as int,
      // num -> double : 15 (int) devient 15.0
      note: (et["note"] as num).toDouble(),
    );
  }
}

void main() {
  // Creation d'un etudiant a partir d'une Map (cad simule un JSON)
  final e = Etudiant.fromMap({
    "prenom": "Mamadou",
    "nom": "Hamani",
    "matricule": 1234,
    "note": 15, 
  });

  // Affectation grace au  setter , 14.5 est valide
  e.moyenne = 14.5;
  // print(e) permet  d'appelle automatiquement toString()
  print(e);

  // 25 est hors limites , le setter affiche le message d'erreur
  e.moyenne = 25; // affiche le message d'erreur
}