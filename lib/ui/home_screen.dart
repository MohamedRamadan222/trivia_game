import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trivia_master/bloc/quiz_cubit.dart';
import 'package:trivia_master/bloc/quiz_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(title: const Text('Trivia Master'), centerTitle: true),
      body: BlocBuilder<QuizCubit, QuizState>(
        builder: (context, state) {
          if (state is QuizLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is QuizError) {
            return Center(
              child: Text(
                state.errMsg,
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
            );
          }
          if (state is QuizPlaying) {
            final quiz = state.quizzes[state.currentIndex];
            return Padding(
              padding: EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Question ${state.currentIndex + 1} / ${state.quizzes.length}",
                    style: const TextStyle(color: Colors.orange, fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    quiz.question,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 40),
                  ...quiz.allAnswers.map(
                    (answer) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(15),
                          ),
                          onPressed: () =>
                              context.read<QuizCubit>().checkAnswer(answer),
                          child: Text(answer),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          if (state is QuizFinished) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Game Over! 🎉",
                    style: TextStyle(color: Colors.white, fontSize: 30),
                  ),
                  Text(
                    "Score: ${state.finalScore} : ${state.totalQuestions}",
                    style: const TextStyle(color: Colors.green, fontSize: 24),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () => context.read<QuizCubit>().restartGame(),
                    child: const Text("Play Again"),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}