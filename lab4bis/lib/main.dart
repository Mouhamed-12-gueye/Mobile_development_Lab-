import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(JoursAleatoires());
}

class JoursAleatoires extends StatefulWidget {
  const JoursAleatoires({super.key});

  @override
  State<JoursAleatoires> createState() => _JoursAleatoiresState();
}

class _JoursAleatoiresState extends State<JoursAleatoires> {
  List<String> joursdelaSemaine = [
    'Lundi',
    'Mardi',
    'Mercrédi',
    'Jeudi',
    'Vendredi',
    'Samedi',
    'Dimanche',
  ];
  int indexJourActuel = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Applications jours aléatoires')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                'Cliquer pour voir un nouveau jour!',
                style: TextStyle(fontSize: 25, color: Colors.red[900]),
              ),
              Text(
                joursdelaSemaine[indexJourActuel],
                style: TextStyle(
                  fontSize: 40,
                  color: Colors.green[900],
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    indexJourActuel = Random().nextInt(7);
                  });
                },
                child: Text(
                  'Générer un jour',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
