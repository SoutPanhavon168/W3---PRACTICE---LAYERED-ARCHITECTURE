import 'dart:io';

import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;

  QuizConsole({required this.quiz});

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');

    while (true) {
      stdout.write('Enter player name (or empty to quit): ');
      String? nameInput = stdin.readLineSync()?.trim();
      if (nameInput == null || nameInput.isEmpty) break;

      Player player = Player(name: nameInput);
      Submission submission = Submission(player: player, quiz: quiz);
      print('Welcome, $nameInput!\n');

      for (var question in quiz.questions) {
        print('Question: ${question.title} (${question.points} Points)');
        print('Choices: ${question.choices} ');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        if (userInput != null && userInput.isNotEmpty) {
          Answer answer = Answer(question: question, answerChoice: userInput);
          submission.addAnswer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }

        print('');
      }

      quiz.addSubmission(submission);

      int score = submission.getScoreInPercentage();
      int totalPoint = submission.getTotalPoint();
      print('--- Quiz Finished for $nameInput ---');
      print('Your score: $score % correct');
      print('Your score in point:$totalPoint');

      print('-- Leaderboard --');
      for (var scoreMap in quiz.getAllPlayerScores()) {
        print(
            '${scoreMap['name']}: ${scoreMap['percentage']}% (${scoreMap['points']} points)');
      }
      print('');
    }
  }
}
