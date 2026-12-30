class ChecklistTopic {
  const ChecklistTopic({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.country,
    required this.flag,
  });

  final String id;
  final String title;
  final String description;
  final String category;
  final String country;
  final String flag;
}

const List<ChecklistTopic> learningChecklistTopics = [
  ChecklistTopic(
    id: 'c1',
    title: 'Practice Respectful Greetings',
    description: 'Learn when to bow, offer Namaste, or greet with "Bonjour" first.',
    category: 'Greetings',
    country: 'Global',
    flag: '🌍',
  ),
  ChecklistTopic(
    id: 'c2',
    title: 'Japan: Bowing & Shoe Etiquette',
    description: 'Understand ojigi angles and removing outdoor shoes at entryways.',
    category: 'Homes',
    country: 'Japan',
    flag: '🇯🇵',
  ),
  ChecklistTopic(
    id: 'c3',
    title: 'India: Sacred Space Customs',
    description: 'Cover shoulders, remove footwear, and greet with Namaste.',
    category: 'Sacred Spaces',
    country: 'India',
    flag: '🇮🇳',
  ),
  ChecklistTopic(
    id: 'c4',
    title: 'China: Tea & Chopstick Manners',
    description: 'Tap two fingers to thank for tea and never rest chopsticks upright.',
    category: 'Dining',
    country: 'China',
    flag: '🇨🇳',
  ),
  ChecklistTopic(
    id: 'c5',
    title: 'France: The Golden "Bonjour" Rule',
    description: 'Always open conversations in shops and cafés with a polite greeting.',
    category: 'Communication',
    country: 'France',
    flag: '🇫🇷',
  ),
  ChecklistTopic(
    id: 'c6',
    title: 'South Korea: Elder Respect at Meals',
    description: 'Wait for the eldest guest to start eating and pour with both hands.',
    category: 'Dining',
    country: 'South Korea',
    flag: '🇰🇷',
  ),
  ChecklistTopic(
    id: 'c7',
    title: 'Italy: Slow Dining & Café Rhythm',
    description: 'Enjoy cappuccino in the morning and wait to request the bill politely.',
    category: 'Dining',
    country: 'Italy',
    flag: '🇮🇹',
  ),
  ChecklistTopic(
    id: 'c8',
    title: 'Morocco: Mint Tea Hospitality',
    description: 'Accept the first glass graciously and dress modestly in old medinas.',
    category: 'Customs',
    country: 'Morocco',
    flag: '🇲🇦',
  ),
  ChecklistTopic(
    id: 'c9',
    title: 'Mexico: Día de los Muertos Meaning',
    description: 'Explore the symbolism of marigolds, candles, and family ofrendas.',
    category: 'Festivals',
    country: 'Mexico',
    flag: '🇲🇽',
  ),
  ChecklistTopic(
    id: 'c10',
    title: 'USA: Personal Space & Tipping',
    description: 'Respect personal spacing, hold doors, and tip 15–20% for table service.',
    category: 'Social',
    country: 'USA',
    flag: '🇺🇸',
  ),
  ChecklistTopic(
    id: 'c11',
    title: 'Mindful Gift Giving',
    description: 'Use both hands for gifts and avoid culturally unlucky items.',
    category: 'Gifts',
    country: 'Global',
    flag: '🎁',
  ),
  ChecklistTopic(
    id: 'c12',
    title: 'Complete the Cultural Quiz',
    description: 'Test your knowledge across all 9 countries with the MCQ quiz.',
    category: 'Practice',
    country: 'Global',
    flag: '🏆',
  ),
];
