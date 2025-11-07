class QuestionModel {
  const QuestionModel(
      this.text,
      this.imagePath,
      this.answers,
      );

  final String text;
  final String imagePath;
  final List<String> answers;

  List<String> shuffleAnswers() {
    final shuffledList = List.of(answers);
    shuffledList.shuffle();
    return shuffledList;
  }
}