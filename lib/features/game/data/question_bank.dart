import '../domain/meme_question.dart';

class QuestionBank {
  static final List<MemeQuestion> questions = [
    const MemeQuestion(
      prompt: 'Your friend says: “I can fix prod in 2 mins.”',
      choices: ['Trust the process', 'Ship it anyway', 'Press X to doubt'],
      correctIndex: 2,
    ),
    const MemeQuestion(
      prompt: 'When the Wi-Fi drops during ranked match:',
      choices: ['Stay calm', 'Lag was my strategy', 'Touch grass'],
      correctIndex: 1,
    ),
    const MemeQuestion(
      prompt: 'Boss asks for “quick tweak” at 5:59 PM:',
      choices: [
        'Tiny change, promise',
        'Open 14 new tickets',
        'I am once again asking...',
      ],
      correctIndex: 1,
    ),
    const MemeQuestion(
      prompt: 'You accidentally open front camera:',
      choices: [
        'Main character moment',
        'Close app instantly',
        'No thoughts, just vibes',
      ],
      correctIndex: 1,
    ),
    const MemeQuestion(
      prompt: 'Typing “haha” after a risky text means:',
      choices: [
        'Pure confidence',
        'Emotional shield activated',
        'Comedic genius',
      ],
      correctIndex: 1,
    ),
    const MemeQuestion(
      prompt: 'Build passes on first try:',
      choices: [
        'A blessed timeline',
        'Something is suspicious',
        'Buy lottery ticket',
      ],
      correctIndex: 2,
    ),
  ];
}
