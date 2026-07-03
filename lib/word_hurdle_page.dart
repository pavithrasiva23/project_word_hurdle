import 'package:flutter/material.dart';
import 'package:project_word_hurdle/helper_functions.dart';
import 'package:project_word_hurdle/word_hurdle_provider.dart';
import 'package:project_word_hurdle/wordle_view.dart';
import 'package:provider/provider.dart';

import 'keyboard_view.dart';

class WordHurdlePage extends StatefulWidget {
  const WordHurdlePage({super.key});

  @override
  State<WordHurdlePage> createState() => _WordHurdlePageState();
}

class _WordHurdlePageState extends State<WordHurdlePage> {
  @override
  void didChangeDependencies() {
    Provider.of<HurdleProvider>(context, listen:false).init();
    super.didChangeDependencies();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Word Hurdle'),
      ),
      body: Center(
        child: Column(
          children: [
            //1) Word Hurdle View
            Expanded(
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.70, //70% of total width,
                child: Consumer<HurdleProvider>(
                  builder: (context, provider, child) =>
                      GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      crossAxisSpacing: 4,
                          mainAxisSpacing: 4),
                      itemCount: provider.hurdleBoard.length,
                      itemBuilder: (context, index){
                       final wordleLetter =  provider.hurdleBoard[index];
                       return WordleViewPage(dto: wordleLetter);
                      }),
                ),
              ),
            ),

            //2) Keyboard View
            Consumer<HurdleProvider>(
              builder: (context, provider, child) =>  KeyboardView(
              excludedLetters: provider.excludedLetters,
                onPressed: (value) {
                provider.inputLetter(value);
                 //print("Value: $value");
                },),
            ),

            //3) Delete & Submit Buttons
            Padding(
                padding: EdgeInsets.all(16),
                child: Consumer<HurdleProvider>(builder: (context, provider, child){
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                     ElevatedButton(
                         onPressed: () => provider.deleteLetter(),
                         child: Text("DELETE")),
                      ElevatedButton(
                          onPressed: ()=> _handleSubmit(provider),
                          child: Text("SUBMIT")),
                    ],
                  );
                })
            ),
          ],
        ),
      ),
    );
  }

  _handleSubmit(HurdleProvider provider){
    ////Please try this
    // if(provider.count != 0){
    //   //put the whole code
    // }
    // else {
    //   null;
    // }
    if(provider.rowInputs.length != provider.lettersPerRow) {
      UIUtils.showScaffoldMsg(context, "Please enter 5 inputs and submit");
      return;
    }
    if(!provider.isAvailWord) {
      UIUtils.showScaffoldMsg(context, "Not a word in my dictionary");
      return;
    }

    if(provider.shouldCheckAnswer) {
      //returns true
      //check answer
      provider.checkAnswer();
    }
    //if wins = true
    if(provider.wins){
      UIUtils.showResult(
          context: context,
          title: 'You Win!!!',
          body: 'The word was ${provider.targetWord}',
          onPlayAgain: (){
            Navigator.pop(context);
            provider.reset();
          },
          onCancel: (){
            Navigator.pop(context);
          });
    } else if(provider.noAttemptsLeft) {
      UIUtils.showResult(
          context: context,
          title: 'You lost!!!',
          body: 'The word was ${provider.targetWord}',
          onPlayAgain: (){
            Navigator.pop(context);
            provider.reset();
          },
          onCancel: (){
            Navigator.pop(context);
          });
    }
  }
}
