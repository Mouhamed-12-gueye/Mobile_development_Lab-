void main() {
  final List<String> jours = [];

  //Affichage si la liste est vide ou pas
  print("La liste est vide: ${jours.isEmpty}");

  //Ajout de jours dans la liste
  jours.add("Lundi");
  jours.add("Mardi");
  jours.add("Mercredi");

  //La taille de la liste
  print("$jours est de taile : ${jours.length}");

  //Ajout de plusiers elements avec ka methode addALL
  jours.addAll(["Jeudi", "Vendredi", "Samedi", "Dimanche"]);

  //Affichage des jours de la semaine
  print("Les ${jours.length} jours de la semaine sont: $jours");

  //Utilisation de fisrt et last
  print("${jours.first}-->${jours.last}");

  //Methode suffle, toList, join
  var ordrealeatoire = jours.toList();
  ordrealeatoire.shuffle();
  print("Dans un ordre aleatoire: ${ordrealeatoire}");
  print("Liste vers CSV: ${jours.join(";")}");

  //La methode sort
  print("Jours non triés: $ordrealeatoire");
  ordrealeatoire.sort((String str1, String str2) => str1.compareTo(str2));
  print("Jours triés: $ordrealeatoire");

  //Fonctions de trie sur des entiers
  var nombres = [13, 4, 15, 6];
  nombres.sort();
  print("Nombres triés: $nombres");

  //La fonction map
  var nouveauxJours = jours.map((Unjour) {
    return Unjour.toUpperCase();
  }).toList();
  print("$jours --> $nouveauxJours");

  //Utilisation de la fonction Reduce
  final nombresReels = <double>[10, 2, 5, 0.5];

  //Calcul de la somme avec reduce
  var somme = nombresReels.reduce((value, element) => value + element);

  //Calcul de lamkyenne
  var moyenne = nombresReels.reduce(
    (value, element) => value + element / nombresReels.length,
  );

  //L'élément maximal
  var max = nombresReels.reduce(
    (value, element) => element > value ? element : value,
  );

  //L'element minimal
  var min = nombresReels.reduce(
    (value, element) => element < value ? element : value,
  );

  //Affichage
  print("Tableau --> ${nombresReels}");

  // les resultats des calculs
  print("Max: $max --Min: $min --Somme: $somme --Moyenne: $moyenne ");

  //Utilisation des methodes forEach et for-in
  //Le double de chaque element
  nombresReels.forEach((element) {
    print("${2 * element}");
  });

  print("---------------------------------------------");

  for (var nb in nombresReels) {
    print("${2 * nb}");
  }
}
