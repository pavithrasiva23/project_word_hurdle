import 'package:flutter/material.dart';
import 'package:project_word_hurdle/wordle_model_class.dart';
class WordleViewPage extends StatelessWidget {
  final WordleDTO dto;
  const WordleViewPage({super.key, required this.dto});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: dto.existsInTarget ? Colors.white60 :
              dto.doesNotExistInTarget ? Colors.blueGrey.shade700 : null, //both condition is false , default bg color (null)
          border: Border.all(color: Colors.amber, width: 1.5),
        ),
        child: Text(dto.letter,

        style: TextStyle(
          fontSize: 16,
          color: dto.existsInTarget? Colors.black : dto.doesNotExistInTarget ? Colors.white54 : Colors.white
        ),),
      ),
    );
  }
}
