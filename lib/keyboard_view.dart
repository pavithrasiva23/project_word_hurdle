import 'package:flutter/material.dart';

const keyboardList = [
  ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'],
  ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'],
  ['Z', 'X', 'C', 'V', 'B', 'N', 'M']
];

class KeyboardView extends StatelessWidget {
final List<String> excludedLetters;
final Function(String) onPressed;
  const KeyboardView({super.key, required this.excludedLetters, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(padding: EdgeInsets.all(4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for(int i = 0; i < keyboardList.length; i++)
            Row(
              children: keyboardList[i].map((e)=> Expanded(
                child: VirtualKey(
                    letter: e,
                    excluded: excludedLetters.contains(e),
                    onPress: (val){
                     onPressed(val);
                    }),
              )).toList(),
            ),
        ],
      ),
      ),
    );
  }
}

class VirtualKey extends StatelessWidget {
  final String letter;
  final bool excluded;
  final Function(String) onPress;
  const VirtualKey({super.key, required this.letter, required this.excluded, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: ()=> onPress(letter),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          //excluded letter in different color
          backgroundColor: excluded ? Colors.red : Colors.black,
          foregroundColor: Colors.white
        ),
        child: Text(letter,
        textAlign: TextAlign.center,
        )
    );
  }
}
