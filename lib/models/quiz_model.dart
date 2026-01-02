class ResponseModel {
  final int responseCode;
  final List<QuizModel> questions;

  ResponseModel({required this.responseCode, required this.questions});

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(
      responseCode: json['response_code'] ?? 0,
      questions: (json['results'] as List)
          .map((e) => QuizModel.fromJson(e))
          .toList(),
    );
  }
}

class QuizModel {
  final String question;
  final String correctAnswer;
  final List<String> allAnswers;

  QuizModel({
    required this.question,
    required this.correctAnswer,
    required this.allAnswers,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    List<String> answers = List<String>.from(json['incorrect_answers']);
    answers.shuffle();
    return QuizModel(
      question: json['question'],
      correctAnswer: json['correct_answer'],
      allAnswers: answers,
    );
  }
}
