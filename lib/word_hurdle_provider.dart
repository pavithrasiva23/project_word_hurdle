import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:english_words/english_words.dart' as words;
import 'package:project_word_hurdle/wordle_model_class.dart';


class HurdleProvider extends ChangeNotifier {
  final random = Random.secure();
  List<String> totalWords = [];
  List<String> rowInputs = [];
  List<String> excludedLetters = [];
  List<WordleDTO> hurdleBoard = [];
  String targetWord = '';
  int count = 0;
  final lettersPerRow = 5;
  int index = 0;
  bool wins = false;
  final totalAttempts = 6;
  int attempts = 0;

  bool get shouldCheckAnswer => rowInputs.length == lettersPerRow;

  //filter only 5 letters words from the 5000 words list
  init(){
    totalWords = words.all.where((e)=> e.length == 5).toList();
    generateBoard();
    generateRandomWord();
  }

  //Wordle board with 30 item list
  generateBoard(){
    hurdleBoard = List.generate(30, (index) => WordleDTO(letter: '')).toList();
  }

  //generateRandomWord
generateRandomWord(){
    targetWord = totalWords[random.nextInt(totalWords.length)].toUpperCase();
    print("Random Word: $targetWord");
}

bool get isAvailWord => totalWords.contains(rowInputs.join('').toLowerCase());

  bool get noAttemptsLeft => attempts == totalAttempts;
//add rowInputs which we are pressing in the keyboard added into this "rowInputs" and
// also perform excludes of that word

inputLetter (String letter){
    if(count < lettersPerRow){
      count++;
      rowInputs.add(letter);
      hurdleBoard[index] = WordleDTO(letter: letter);
      index++;
      notifyListeners();
      print(rowInputs);
    }
}

  void deleteLetter(){
    if(rowInputs.isNotEmpty){
      rowInputs.removeAt(rowInputs.length - 1);
      print("Delete: $rowInputs");
    }

    if(count > 0){ //5>0
      hurdleBoard[index - 1] = WordleDTO(letter: '');
      count--;
      index--;
  }
    notifyListeners();
  }

  void checkAnswer() {
  final input = rowInputs.join('');
  if(targetWord == input){
    wins = true;
  }
  else {
  _markLetterOnBoard();
  //attempts
    if(attempts < totalAttempts){ //(2 < 6) == totally 6 attempts
     _goToNextRow();
    }
  }
  }

  void _markLetterOnBoard() {
  for(int i = 0; i < hurdleBoard.length; i++){
    if(hurdleBoard[i].letter.isNotEmpty && targetWord.contains(hurdleBoard[i].letter)){
      hurdleBoard[i].existsInTarget = true;
    }
    else if (hurdleBoard[i].letter.isNotEmpty && !targetWord.contains(hurdleBoard[i].letter)){
      hurdleBoard[i].doesNotExistInTarget = true;
      excludedLetters.add(hurdleBoard[i].letter);
    }
  }
  notifyListeners();
  }

  void _goToNextRow() {
  attempts++;
  count = 0;
  rowInputs.clear();
  print("Attempts: $attempts / $totalAttempts");
  }

  void reset() {
  count = 0;
  index = 0;
  rowInputs.clear();
  hurdleBoard.clear();
  excludedLetters.clear();
  attempts = 0;
  wins = false;
  targetWord = '';
  generateBoard();
  generateRandomWord();
  notifyListeners();
  }

}