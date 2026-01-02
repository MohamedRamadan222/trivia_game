import 'package:trivia_master/models/quiz_model.dart';

abstract class QuizState {}

class QuizInitial extends QuizState {}

class QuizLoading extends QuizState {}

class QuizError extends QuizState {
  final String errMsg;

  QuizError(this.errMsg);
}

class QuizPlaying extends QuizState {
  final List<QuizModel> quizzes;
  final int currentIndex;
  final int score;

  QuizPlaying({
    required this.quizzes,
    required this.currentIndex,
    required this.score,
  });
}

class QuizFinished extends QuizState {
  final int finalScore;
  final int totalQuestions;

  QuizFinished(this.finalScore, this.totalQuestions);
}
