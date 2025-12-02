class Model {
  final String question;
  final Map<String, bool> answer;

  Model({required this.question, required this.answer});
}

final List<Model> question = [
Model(question: "What is the most accurate description of Flutter?", 
answer: {
"Google's UI toolkit for building natively compiled applications": true,
"A relational databasw management system": false,
"A new programming language for web development only": false,
"An Integrated Development Environment (IDE) for java": false,
}),
Model(question: "which programming language is flutter primarily based on?", 
answer: {
"Java": false,
"Python": false,
"Dart": true,
"Swift": false,
}),
Model(question: "What is the core concept for building the UI in Flutter?", 
answer: {
"Widget": true,
"Activity": false,
"Div": false,
"Controller": false,
}),
Model(question: "What is the main difference between StatelessWidget and StatefulWidget?", 
answer: {
"StatelessWidget has a mutable state": false,
"StatefulWidget has con change it's State and information during runtime": true,
"Neither can change their state": false,
"Statefulwidget is used only for static images": false,
})
];