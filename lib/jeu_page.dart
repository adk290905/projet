import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

class JeuPage extends StatefulWidget {
  const JeuPage({super.key});

  @override
  State<JeuPage> createState() => _JeuPageState();
}

class _Player {
  const _Player({required this.name, required this.assetPath});

  final String name;
  final String assetPath;
}

class _JeuPageState extends State<JeuPage> {
  final Random _random = Random();

  final List<_Player> _players = const [
    _Player(name: 'Kylian Mbappé', assetPath: 'assets/images/joueur1.jpg'),
    _Player(name: 'Lionel Messi', assetPath: 'assets/images/joueur2.jpg'),
    _Player(name: 'Cristiano Ronaldo', assetPath: 'assets/images/joueur3.jpg'),
    _Player(name: 'Neymar Jr', assetPath: 'assets/images/joueur4.jpg'),
    _Player(name: 'Erling Haaland', assetPath: 'assets/images/joueur5.jpg'),
    _Player(name: 'Kevin De Bruyne', assetPath: 'assets/images/joueur6.jpg'),
    _Player(name: 'Vinícius Jr', assetPath: 'assets/images/joueur7.jpg'),
    _Player(
      name: 'Robert Lewandowski',
      assetPath: 'assets/images/joueur8.jpg',
    ),
    _Player(name: 'Mohamed Salah', assetPath: 'assets/images/joueur9.jpg'),
  ];

  int _score = 0;
  _Player? _currentPlayer;
  List<String> _options = const [];
  bool _locked = false;
  Timer? _nextQuestionTimer;

  @override
  void initState() {
    super.initState();
    genererQuestion();
  }

  @override
  void dispose() {
    _nextQuestionTimer?.cancel();
    super.dispose();
  }

  void genererQuestion() {
    _nextQuestionTimer?.cancel();

    final correct = _players[_random.nextInt(_players.length)];

    final wrongs = _players.where((p) => p.name != correct.name).toList()
      ..shuffle(_random);
    final options = <String>[
      correct.name,
      wrongs[0].name,
      wrongs[1].name,
      wrongs[2].name,
    ]..shuffle(_random);

    setState(() {
      _currentPlayer = correct;
      _options = options;
      _locked = false;
    });
  }

  void verifierReponse(String nomChoisi) {
    if (_locked) return;
    final current = _currentPlayer;
    if (current == null) return;

    setState(() => _locked = true);

    final bonneReponse = nomChoisi == current.name;
    setState(() {
      if (bonneReponse) {
        _score += 10;
      } else {
        _score = max(0, _score - 5);
      }
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(bonneReponse ? 'Bien joué ! 🎉' : 'Mauvaise réponse 😢'),
        duration: const Duration(milliseconds: 700),
      ),
    );

    _nextQuestionTimer = Timer(
      const Duration(milliseconds: 800),
      () {
        if (!mounted) return;
        genererQuestion();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final player = _currentPlayer;

    return Scaffold(
      appBar: AppBar(title: const Text('Jeu des Footballeurs')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Score : $_score',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Container(
              height: 250,
              alignment: Alignment.center,
              color: Colors.black.withValues(alpha: 0.05),
              child: player == null
                  ? const SizedBox.shrink()
                  : Image.asset(player.assetPath, fit: BoxFit.contain),
            ),
            const SizedBox(height: 20),
            const Text('Qui est ce joueur ?', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _options.map((name) {
                return SizedBox(
                  width: (MediaQuery.of(context).size.width - 16 * 2 - 12) / 2,
                  child: ElevatedButton(
                    onPressed: _locked ? null : () => verifierReponse(name),
                    child: Text(name, textAlign: TextAlign.center),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

