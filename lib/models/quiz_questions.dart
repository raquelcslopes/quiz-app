class QuizQuestion {
  QuizQuestion (this.question, this.answers);

  final String question;
  final List <String> answers;

  List<String> getShuffledAnswers () {
    //creates a new list of answers 
   final shuffledList = List.of(answers);
   shuffledList.shuffle();
   return shuffledList;
  }
}