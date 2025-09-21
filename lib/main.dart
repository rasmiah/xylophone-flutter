import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(XylophoneApp());

class XylophoneApp extends StatelessWidget {
  void playSound( int soundNumber ){
    final Player= AudioPlayer();
    Player.play(AssetSource('note$soundNumber.wav'));
  }
  Expanded builtKey({ required Color color, required int soundNumder }){
   return Expanded(
      child: TextButton(
        child: Text('Play Sound'),
        style: TextButton.styleFrom(
          backgroundColor: color,
        ),
        onPressed: () {
          playSound(soundNumder);
        },
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                builtKey(color: Colors.red, soundNumder: 1),
                builtKey(color: Colors.orange, soundNumder: 2),
                builtKey(color: Colors.yellow, soundNumder: 3),
                builtKey(color: Colors.green, soundNumder: 4),
                builtKey(color: Colors.teal, soundNumder: 5),
                builtKey(color: Colors.blue, soundNumder: 6),
                builtKey(color: Colors.purple, soundNumder: 7),
                          ]
            ),
          ),
        ),
      ),
    );
  }
}
