//Model Class

class WordleDTO {
  String letter;
  bool existsInTarget;
  bool doesNotExistInTarget;

  WordleDTO({
    required this.letter,
    this.existsInTarget = false,
    this.doesNotExistInTarget = false});
}