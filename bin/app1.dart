import 'package:app1/models/models/etudiant.dart';
import 'package:app1/models/services/api_service.dart';
void main() async {
  print("Salut le monde !");

  // Ancien constructeur positionnel (desactive)
  // Etudiant e = Etudiant("Ibrahima", "Gueye", 2044, 18.4);

  // Creation avec le constructeur nomme , ordre des parametres libre
  Etudiant e = Etudiant(
    matricule: 300,
    prenom: "Ibrahima",
    note: 18.4,
    nom: "Gueye",
  );

  // Lecture des champs publics un par un
  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.note);

  // Ligne de separation , repetee la chaine 100 fois
  print("-" * 100);

  // ici le getter moyenne est appele automatiquement
  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  // Constante  a la compilation
  const annee = 2026;
  print("L'annee est : $annee");

  print("-" * 100);

  // Affectation via le setter 
  e.moyenne = 18.4;
  print(e.moyenne);

  // Appel explicite de toString()
  print(e.toString());

  print("-" * 100);
  print(e); // appelle automatiquement toString()

  // Donnees brutes facon JSON, stockees dans une Map
  Map<String, dynamic> etudiant = {
    "prenom": "Abdoul Razak",
    "nom": "ISSAKA",
    "matricule": 5600,
    "moyenne": 18,
    "note": 18.75,
  };

  print("-" * 100);
  print("Affichage du map");

  // Acees aux valeurs par leur cle
  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["moyenne"]);
  print(etudiant["note"]);

  print("-" * 100);
  print("Construction manuelle depuis le map");

  // Conversion "a la main" , chaque cle est extraite et castee
  Etudiant e2 = Etudiant(
    matricule: etudiant["matricule"],
    prenom: etudiant["prenom"],
    note: (etudiant["note"] as num).toDouble(),
    nom: etudiant["nom"],
  );
  // La moyenne passe par le setter, d'ou la conversion num -> double
  e2.moyenne = (etudiant["moyenne"] as num).toDouble();
  print(e2);

  print("-" * 100);
  print("La methode fromMap");

  // Meme resultat que e2, mais dans un seul appel 
  Etudiant e3 = Etudiant.fromMap(etudiant);
  
  // Modification de la moyenne via le setter (19 est valide)
  e3.moyenne = 19 ;
  
  print(e3.toString());

  // Liste de plusieurs etudiants sous forme de Map 
  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "Abdoul Razak",
      "nom": "ISSAKA",
      "matricule": 5600,
      "moyenne": 18,
      "note": 18.75,
    },
    {
      "prenom": "Mamadou",
      "nom": "HAMANI",
      "matricule": 1234,
      "moyenne": 14.5,
      "note": 15,
    },   
  ];

  print("|" * 100);

  print("Utilisation de Foreach");

  // Parcourire avec forEach : conversion Map -> Etudiant puis affichage
  etudiants.forEach((e) {
    print(Etudiant.fromMap(e).toString());
  });

  print("|" * 100);

  print("Utilisation de For in");


  // Parcours avec for in , meme logique mais de  syntaxe differente
  for (var e in etudiants) {
    print(Etudiant.fromMap(e).toString());
  }

  // Appel HTTP asynchrone : on attend la reponse de l'API
  final result = await ApiService.getData("https://jsonplaceholder.typicode.com/users");

  // Conversion de la reponse (List dynamique) en liste de Map typees
  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

  print("|" * 100);
  // Affichage des champs utiles de chaque utilisateur renvoye par l'API
  for (var e in value) {
    print("Nom : ${e["name"]} Email : ${e["email"]} Username : ${e["username"]}");
  }
}