import 'package:my_first_project/domain/quiz.dart';
import 'package:test/test.dart';

main() {
  test('My first test', () {
    Question q1 =
        Question(title: "4-2", choices: ["1", "2", "3"], goodChoice: "2");
    Question q2 =
        Question(title: "4+2", choices: ["4", "6", "8"], goodChoice: "6");

    Quiz quiz = Quiz(questions: [q1, q2]);
    Player player = Player(name: "Test");
    Submission submission = Submission(player: player, quiz: quiz);

    submission.addAnswer(Answer(question: q1, answerChoice: "2"));
    submission.addAnswer(Answer(question: q2, answerChoice: "6"));
    quiz.addSubmission(submission);

    expect(submission.getScoreInPercentage(), equals(100));
    expect(submission.getTotalPoint(), equals(2));
  });

  test('one right and one wrong', () {
    Question q1 = Question(
        title: '1+3', choices: ['1', '2', '3'], goodChoice: '3', points: 10);
    Question q2 = Question(
        title: '1+1', choices: ['1', '2', '3'], goodChoice: '2', points: 50);

    Quiz quiz = Quiz(questions: [q1, q2]);
    Player player = Player(name: "Test");
    Submission submission = Submission(player: player, quiz: quiz);
    submission.addAnswer(Answer(question: q1, answerChoice: '3'));
    submission.addAnswer(Answer(question: q2, answerChoice: '5'));
    quiz.addSubmission(submission);
    expect(submission.getScoreInPercentage(), equals(50));
    expect(submission.getTotalPoint(), equals(10));
  });

  group('Multiple Players', () {
    test('Add players and check the submissions scores are valid', () {
      Question q1 = Question(
          title: "Q1", choices: ["Paris"], goodChoice: "Paris", points: 10);
      Question q2 =
          Question(title: "Q2", choices: ["4"], goodChoice: "4", points: 50);
      Quiz quiz = Quiz(questions: [q1, q2]);

      Player roman = Player(name: "ROMAN");
      Submission romanSub = Submission(player: roman, quiz: quiz);
      romanSub.addAnswer(Answer(question: q1, answerChoice: "Paris"));
      romanSub.addAnswer(Answer(question: q2, answerChoice: "4"));
      quiz.addSubmission(romanSub);

      Player hugo = Player(name: "HUGO");
      Submission hugoSub = Submission(player: hugo, quiz: quiz);
      hugoSub.addAnswer(Answer(question: q1, answerChoice: "Wrong"));
      hugoSub.addAnswer(Answer(question: q2, answerChoice: "Wrong"));
      quiz.addSubmission(hugoSub);

      romanSub.addAnswer(Answer(question: q1, answerChoice: "Wrong"));
      romanSub.addAnswer(Answer(question: q2, answerChoice: "4")); // Keep Q2
      quiz.addSubmission(romanSub);

      var scores = quiz.getAllPlayerScores();
      expect(scores.length, 2);
      expect(scores.firstWhere((s) => s['name'] == "ROMAN")['percentage'],
          equals(50));
      expect(
          scores.firstWhere((s) => s['name'] == "ROMAN")['points'], equals(50));
      expect(scores.firstWhere((s) => s['name'] == "HUGO")['percentage'],
          equals(0));
      expect(
          scores.firstWhere((s) => s['name'] == "HUGO")['points'], equals(0));
    });
  });
}
