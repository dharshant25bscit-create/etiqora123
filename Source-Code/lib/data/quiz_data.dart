class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.country,
    required this.flag,
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String country;
  final String flag;
  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

const List<QuizQuestion> culturalQuizQuestions = [
  QuizQuestion(
    id: 'q1',
    country: 'Japan',
    flag: '🇯🇵',
    category: 'Dining',
    question: 'What should you say before starting a meal in Japan to express gratitude?',
    options: [
      'Sayonara',
      'Itadakimasu',
      'Arigato gozaimasu',
      'Oyasumi',
    ],
    correctIndex: 1,
    explanation:
        '"Itadakimasu" means "I humbly receive" and thanks everyone who prepared and provided the meal.',
  ),
  QuizQuestion(
    id: 'q2',
    country: 'France',
    flag: '🇫🇷',
    category: 'Greetings',
    question: 'What is the polite first thing to say when entering a shop or café in France?',
    options: [
      'Ask straight for the price',
      'Wave to the clerk',
      'Say "Bonjour" or "Bonsoir"',
      'Wait silently at the door',
    ],
    correctIndex: 2,
    explanation:
        'Opening with "Bonjour" (or "Bonsoir" in the evening) acknowledges the person before any request.',
  ),
  QuizQuestion(
    id: 'q3',
    country: 'India',
    flag: '🇮🇳',
    category: 'Sacred Spaces',
    question: 'What should visitors normally do before entering a temple in India?',
    options: [
      'Remove their footwear',
      'Bring a large gift basket',
      'Keep sunglasses on',
      'Speak loudly to greet staff',
    ],
    correctIndex: 0,
    explanation:
        'Removing shoes and dressing modestly shows respect for the sanctity of temples, mosques, and gurdwaras.',
  ),
  QuizQuestion(
    id: 'q4',
    country: 'China',
    flag: '🇨🇳',
    category: 'Customs',
    question: 'How can you silently thank someone who refills your teacup in China?',
    options: [
      'Lift the cup above your head',
      'Tap two fingers gently on the table',
      'Place chopsticks on the cup',
      'Clap your hands twice',
    ],
    correctIndex: 1,
    explanation:
        'Gently tapping two fingers next to your cup symbolizes a respectful bow of thanks without interrupting conversation.',
  ),
  QuizQuestion(
    id: 'q5',
    country: 'South Korea',
    flag: '🇰🇷',
    category: 'Dining',
    question: 'At a shared Korean meal, who traditionally lifts their spoon first?',
    options: [
      'The youngest guest',
      'The server',
      'The eldest person at the table',
      'Whoever sits closest to the door',
    ],
    correctIndex: 2,
    explanation:
        'Waiting for the eldest person to start honors seniority and harmony around the table.',
  ),
  QuizQuestion(
    id: 'q6',
    country: 'Italy',
    flag: '🇮🇹',
    category: 'Dining',
    question: 'When is cappuccino traditionally ordered in Italy?',
    options: [
      'Late at night after dinner',
      'In the morning at breakfast',
      'Alongside seafood pasta',
      'Only on Sundays',
    ],
    correctIndex: 1,
    explanation:
        'Italians enjoy cappuccino in the morning and usually switch to espresso after lunch or dinner.',
  ),
  QuizQuestion(
    id: 'q7',
    country: 'Morocco',
    flag: '🇲🇦',
    category: 'Hospitality',
    question: 'What drink is poured from a height as a symbol of Moroccan hospitality?',
    options: [
      'Iced espresso',
      'Sweet mint tea',
      'Ginger lemonade',
      'Sparkling apple cider',
    ],
    correctIndex: 1,
    explanation:
        'Sweet mint tea is a cherished welcome gesture in homes and shops across Morocco.',
  ),
  QuizQuestion(
    id: 'q8',
    country: 'Mexico',
    flag: '🇲🇽',
    category: 'Festivals',
    question: 'Which vibrant festival honors departed loved ones with marigolds and ofrendas?',
    options: [
      'Hanami',
      'Chuseok',
      'Día de los Muertos',
      'Thanksgiving',
    ],
    correctIndex: 2,
    explanation:
        'Día de los Muertos celebrates loved ones through joyful remembrance, candles, marigolds, and favorite foods.',
  ),
  QuizQuestion(
    id: 'q9',
    country: 'China',
    flag: '🇨🇳',
    category: 'Gifts',
    question: 'Which gift is traditionally avoided in China due to unlucky symbolism?',
    options: [
      'Fresh oranges',
      'Clocks',
      'Quality loose-leaf tea',
      'Red envelopes',
    ],
    correctIndex: 1,
    explanation:
        'Gifting a clock sounds similar to a phrase associated with attending a funeral in Chinese.',
  ),
  QuizQuestion(
    id: 'q10',
    country: 'USA',
    flag: '🇺🇸',
    category: 'Social',
    question: 'What is the typical restaurant tip for attentive sit-down service in the USA?',
    options: [
      '0% (tipping is refused)',
      '2–3%',
      '15–20%',
      '50%',
    ],
    correctIndex: 2,
    explanation:
        'Leaving a 15–20% tip for table service is a standard hospitality custom across the United States.',
  ),
];
