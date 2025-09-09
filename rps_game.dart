import 'package:flutter/material.dart';
import 'dart:math';
import 'main.dart';

class RPSGame extends StatefulWidget {
  const RPSGame({super.key});

  @override
  State<RPSGame> createState() => _RPSGameState();
}

class _RPSGameState extends State<RPSGame> {
  String _userChoice = '', _appChoice = '', _result = 'Elige una opción';
  int _userScore = 0, _appScore = 0;
  final List<String> _options = ['Piedra', 'Papel', 'Tijera'];

  void _play(String userChoice) {
    final appChoice = _options[Random().nextInt(3)];
    String result;

    if (userChoice == appChoice) {
      result = 'Empate';
    } else if ((userChoice == 'Piedra' && appChoice == 'Tijera') ||
        (userChoice == 'Papel' && appChoice == 'Piedra') ||
        (userChoice == 'Tijera' && appChoice == 'Papel')) {
      result = '¡Ganaste!';
      _userScore++;
    } else {
      result = 'Perdiste';
      _appScore++;
    }

    setState(() {
      _userChoice = userChoice;
      _appChoice = appChoice;
      _result = result;
    });
  }

  void _resetScore() {
    setState(() {
      _userScore = 0;
      _appScore = 0;
      _userChoice = '';
      _appChoice = '';
      _result = 'Elige una opción';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Piedra, Papel o Tijera'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _resetScore),
        ],
      ),
      drawer: const AppDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Text('Tú'),
                    Text('$_userScore', style: const TextStyle(fontSize: 40)),
                  ],
                ),
                Column(
                  children: [
                    const Text('App'),
                    Text('$_appScore', style: const TextStyle(fontSize: 40)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              _result,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            if (_userChoice.isNotEmpty)
              Text('Tú: $_userChoice  |  App: $_appChoice'),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _play('Piedra'),
                  child: const Text('✊'),
                ),
                ElevatedButton(
                  onPressed: () => _play('Papel'),
                  child: const Text('✋'),
                ),
                ElevatedButton(
                  onPressed: () => _play('Tijera'),
                  child: const Text('✌️'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // BOTÓN DE REINICIO AÑADIDO
            ElevatedButton.icon(
              onPressed: _resetScore,
              icon: const Icon(Icons.refresh),
              label: const Text('Reiniciar Marcador'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
