void main(List<String> args){
  Note note= new Note(matiere: "Algorithmique");
  note.note=18;
  print("Affichage d'une note");
  print("Note= $note");
  note+1;
  print("Avec bonus: $note");
  print("\n\n\n");

//La classe personne 
Personne p=new Personne("Mamadou NDIAYE", "+221 77 123 45 67", false, 20);
print("Affichage d'une personne: $p");
}



class Note{
  final matiere; 
  double note;
  double coeficient;

  //Constructeur 
  Note({
    required this.matiere, 
    this.note=0, 
    this.coeficient=1
  });

 //Surchrge de la methode toString herité de la classe objet
 @override
 String toString(){
  return "\n $matiere --> $note (coef $coeficient)";
 } 

 //Methode ecrite evc la style arrow 
 bool est_validee() => note>=10 ? true : false;

 //Surcharge de l'operateur plus 
 double operator +(double bonus) => this.note += bonus; 
}


//Classe Personne
class Personne {
  String? nom;
  String? numeroTelephone; 
  bool? estMarie;
  int? age;

  //Constructeur avec une ecriture simplifiée
  Personne(this.nom, this.numeroTelephone, this.estMarie, this.age);
//Surchargement de lamethode toString 
@override 
String toString(){
  String str = "-" * 100;
  str+="\nPrenomet nom: $nom"
        "\nTelephone: $numeroTelephone"
        "\nEst marié: $estMarie"
        "\nAge: $age.";
        return str;
}
  }
