void main(List<String> args) {
  //Creation d'un set
  var unEnsemble = <int>{};
  //Ajout
  unEnsemble.add(1);
  unEnsemble.addAll({99, 15, 5, 2});
  print("Un ensemble= $unEnsemble");

  //Creation avec specifictaion su typw
  Set<int> unAutreEnsemble = {1, 2, 3, 4, 1, 3, 3};

  //Suppression des doublons meme is on en ajoute
  print("Contenu de l'ensemble sans repetition --> $unAutreEnsemble");

  //Teste d'inclusion avec la methode contains
  print("---> 1 inclu dans unEmsemble: ${unEnsemble.contains(1)}");
  print("---> 99 inclu dans unAutreEnsemble: ${unAutreEnsemble.contains(99)}");

  //Intersection de deux ensemble
  var intersection = unEnsemble.intersection(unAutreEnsemble);

  //Union de deux ensembles
  var union = unEnsemble.union(unAutreEnsemble);

  //Metodes de difference
  var difference1 = unEnsemble.difference(unAutreEnsemble);
  var difference2 = unAutreEnsemble.difference(unEnsemble);

  print("INTERSECTION --> $unEnsemble inter $unAutreEnsemble = $intersection");
  print("UNION --> $unEnsemble union $unAutreEnsemble = $union");
  print("DIFFERENCE --> $unEnsemble - $unAutreEnsemble = $difference1");
  print("DIFFERENCE --> $unAutreEnsemble - $unEnsemble = $difference2");

  //Parcours avec des operateurs
  print("Utilisation d'iterateurs");
  for (var n in unEnsemble) {
    print(n);
  }
}
