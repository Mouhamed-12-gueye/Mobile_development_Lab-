void main(List<String> args) {
  var superficieRegions = Map<String, int>();
  //Initilalisation avec des valeurs
  superficieRegions = {"Dakar": 547, "Ziguinchor": 7352, "Saint-Louis": 19241};

  //Ajout des nouveaux elements dans le Map
  superficieRegions["Diourbel"] = 4824;
  superficieRegions["Tambacounda"] = 42364;
  superficieRegions["Thies"] = 6670;

  print("Superficie des regions ${superficieRegions}");

  //Utilisation de forEach dans un Map
  print("Meilleure representation");
  superficieRegions.forEach((String key, int value) {
    print("${key.padRight(15)} --> ${value}");
  });

  printEmployer();
}

//Fonction employé
void printEmployer() {
  Map employers = {
    200: {
      "nom": "Abdoulaye Ndiaye",
      "service": "Comptablité",
      "salaire": 800000,
    },

    201: {"nom": "Mareme Diouf", "service": "Vente", "salaire": 950000},

    202: {"nom": "Fatou Diallo", "service": "Marketing", "salaire": 975000},
  };

  print("-" * 85);
  String headerLine = "|" + "ID".padLeft(20) + "|";

  employers[200].keys.forEach((element) {
    headerLine += element.toString().padLeft(20) + "|";
  });
  print(headerLine);
  print("-" * 85);

  employers.forEach((keyEmployer, dataEmployer) {
    print(
      "|${keyEmployer.toString().padLeft(20)}"
      "|${dataEmployer['nom'].padleft(20)}"
      "|${dataEmployer['service'].padleft(20)}"
      "|${dataEmployer['salaire'].toString().padLeft(20)}",
    );
    print("-" * 85);
  });
}
