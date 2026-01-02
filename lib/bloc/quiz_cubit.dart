import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trivia_master/bloc/quiz_state.dart';
import 'package:trivia_master/repos/quiz_repository.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(QuizInitial());

  void loadQuiz() async {
    emit(QuizLoading());
    try {
      final quizzes = await QuizRepository.getAllData();
      emit(QuizPlaying(quizzes: quizzes, currentIndex: 0, score: 0));
    } catch (e) {
      throw Exception('Error in loading questions $e');
    }
  }

  void checkAnswer(String selectedAnswer) {
    if (state is QuizPlaying) {
      final currentState = state as QuizPlaying;
      final currentQuiz = currentState.quizzes[currentState.currentIndex];
      int newScore = currentState.score;
      // if  the answer is right add a point
      if (selectedAnswer == currentQuiz.correctAnswer) {
        newScore++;
      }
      // check if its the last Question
      if (currentState.currentIndex + 1 < currentState.quizzes.length) {
        emit(
          QuizPlaying(
            quizzes: currentState.quizzes,
            currentIndex: currentState.currentIndex + 1,
            score: newScore,
          ),
        );
      } else {
        emit(QuizFinished(newScore, currentState.quizzes.length));
      }
    }
  }

  void restartGame() {
    loadQuiz();
  }
}
