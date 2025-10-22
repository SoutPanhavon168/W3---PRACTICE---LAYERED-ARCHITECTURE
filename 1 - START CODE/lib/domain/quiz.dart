class Question {
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int points;

  Question(
      {required this.title,
      required this.choices,
      required this.goodChoice,
      this.points = 1});
}

class Answer {
  final Question question;
  final String answerChoice;

  Answer({required this.question, required this.answerChoice});

  bool isGood() {
    return this.answerChoice == question.goodChoice;
  }
}

class Player {
  String name;
  Player({required this.name});
}

class Submission {
  final Player player;
  final List<Answer> answers = [];
  final Quiz quiz;

  Submission({required this.player, required this.quiz});

  void addAnswer(Answer answer) {
    this.answers.add(answer);
  }

  int getTotalPoint() {
    int totalPoint = 0;
    for (Answer answer in answers) {
      if (answer.isGood()) {
        totalPoint += answer.question.points;
      }
    }
    return totalPoint;
  }

  int getScoreInPercentage() {
    int totalScore = 0;
    for (Answer answer in answers) {
      if (answer.isGood()) {
        totalScore++;
      }
    }
    return ((totalScore / quiz.questions.length) * 100).toInt();
  }
}

class Quiz {
  List<Question> questions;
  List<Submission> submissions = [];

  Quiz({required this.questions});

  void addSubmission(Submission submission) {
    submissions.removeWhere((s) => s.player.name == submission.player.name);
    submissions.add(submission);
  }

  List<Map<String, dynamic>> getAllPlayerScores() {
    return submissions
        .map((s) => {
              'name': s.player.name,
              'percentage': s.getScoreInPercentage(),
              'points': s.getTotalPoint(),
            })
        .toList();
  }

  List<Answer> answers = [];
  void addAnswer(Answer answer) {
    this.answers.add(answer);
  }

  int getScoreInPercentage() {
    int totalScore = 0;
    for (Answer answer in answers) {
      if (answer.isGood()) {
        totalScore++;
      }
    }
    return ((totalScore / questions.length) * 100).toInt();
  }

  int getTotalPoint() {
    int totalPoint = 0;
    for (Answer answer in answers) {
      if (answer.isGood()) {
        totalPoint += answer.question.points;
      }
    }
    return totalPoint;
  }
}
