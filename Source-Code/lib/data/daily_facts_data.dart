class DailyEtiquetteFact {
  const DailyEtiquetteFact({
    required this.countryId,
    required this.countryName,
    required this.flag,
    required this.topic,
    required this.fact,
  });

  final String countryId;
  final String countryName;
  final String flag;
  final String topic;
  final String fact;
}

const List<DailyEtiquetteFact> dailyEtiquetteFacts = [
  DailyEtiquetteFact(
    countryId: 'japan',
    countryName: 'Japan',
    flag: '🇯🇵',
    topic: 'Business Cards',
    fact:
        'Present and receive business cards (meishi) with both hands, pause to read them, and keep them neatly on the table during meetings.',
  ),
  DailyEtiquetteFact(
    countryId: 'india',
    countryName: 'India',
    flag: '🇮🇳',
    topic: 'Right-Hand Custom',
    fact:
        'Use your right hand when giving or receiving gifts, food, or money as a traditional sign of warmth and respect.',
  ),
  DailyEtiquetteFact(
    countryId: 'france',
    countryName: 'France',
    flag: '🇫🇷',
    topic: 'The Bonjour Rule',
    fact:
        'Opening every shop or café interaction with a clear "Bonjour" (or "Bonsoir") is considered essential courtesy across France.',
  ),
  DailyEtiquetteFact(
    countryId: 'china',
    countryName: 'China',
    flag: '🇨🇳',
    topic: 'Tea Gratitude',
    fact:
        'When someone refills your teacup, gently tapping two fingers on the table next to your cup silently says "thank you."',
  ),
  DailyEtiquetteFact(
    countryId: 'korea',
    countryName: 'South Korea',
    flag: '🇰🇷',
    topic: 'Dining Order',
    fact:
        'Wait for the eldest person at the table to lift their spoon first before starting a shared Korean meal.',
  ),
  DailyEtiquetteFact(
    countryId: 'italy',
    countryName: 'Italy',
    flag: '🇮🇹',
    topic: 'Coffee Rhythm',
    fact:
        'Cappuccino is traditionally enjoyed in the morning; after lunch or dinner, locals typically order a quick espresso.',
  ),
  DailyEtiquetteFact(
    countryId: 'morocco',
    countryName: 'Morocco',
    flag: '🇲🇦',
    topic: 'Mint Tea',
    fact:
        'Sweet mint tea poured from a height is a prized symbol of Moroccan hospitality—accepting the first glass shows gratitude.',
  ),
  DailyEtiquetteFact(
    countryId: 'mexico',
    countryName: 'Mexico',
    flag: '🇲🇽',
    topic: 'Table Warmth',
    fact:
        'Saying "Buen provecho" to nearby diners when passing or leaving a table is a cherished everyday courtesy.',
  ),
  DailyEtiquetteFact(
    countryId: 'usa',
    countryName: 'USA',
    flag: '🇺🇸',
    topic: 'Personal Space',
    fact:
        'Maintaining about an arm’s length of personal space and holding doors open for people behind you are standard everyday manners.',
  ),
];

DailyEtiquetteFact getDailyEtiquetteFact([DateTime? date]) {
  final now = date ?? DateTime.now();
  final startOfYear = DateTime(now.year, 1, 1);
  final dayOfYear = now.difference(startOfYear).inDays;
  return dailyEtiquetteFacts[dayOfYear % dailyEtiquetteFacts.length];
}
