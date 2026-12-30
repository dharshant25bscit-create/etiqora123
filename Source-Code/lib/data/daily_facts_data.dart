class DailyEtiquetteFact {
  const DailyEtiquetteFact({
    required this.countryId,
    required this.countryName,
    required this.flag,
    required this.topic,
    required this.fact,
    required this.whyItMatters,
    required this.actionTip,
  });

  final String countryId;
  final String countryName;
  final String flag;
  final String topic;
  final String fact;
  final String whyItMatters;
  final String actionTip;
}

const List<DailyEtiquetteFact> dailyEtiquetteFacts = [
  DailyEtiquetteFact(
    countryId: 'japan',
    countryName: 'Japan',
    flag: '🇯🇵',
    topic: 'Business Cards',
    fact:
        'Present and receive business cards (meishi) with both hands, pause to read them, and keep them neatly on the table during meetings.',
    whyItMatters:
        'A business card represents the person’s identity and role, so handling it thoughtfully conveys sincere respect.',
    actionTip:
        'Take two seconds to look at the card and acknowledge the person’s name before placing it carefully down.',
  ),
  DailyEtiquetteFact(
    countryId: 'india',
    countryName: 'India',
    flag: '🇮🇳',
    topic: 'Right-Hand Custom',
    fact:
        'Use your right hand when giving or receiving gifts, food, or money as a traditional sign of warmth and respect.',
    whyItMatters:
        'Across much of South Asia, the right hand is reserved for auspicious gestures, hospitality, and sharing meals.',
    actionTip:
        'Pass tea cups, sweets, or notes with your right hand (or both hands for extra politeness).',
  ),
  DailyEtiquetteFact(
    countryId: 'france',
    countryName: 'France',
    flag: '🇫🇷',
    topic: 'The Bonjour Rule',
    fact:
        'Opening every shop or café interaction with a clear "Bonjour" (or "Bonsoir") is considered essential courtesy across France.',
    whyItMatters:
        'It recognizes the other person as an individual before making a request, setting a warm, respectful tone.',
    actionTip:
        'Smile and say "Bonjour" as soon as you step inside, and finish with "Merci, bonne journée!"',
  ),
  DailyEtiquetteFact(
    countryId: 'china',
    countryName: 'China',
    flag: '🇨🇳',
    topic: 'Tea Gratitude',
    fact:
        'When someone refills your teacup, gently tapping two fingers on the table next to your cup silently says "thank you."',
    whyItMatters:
        'This graceful custom allows you to express appreciation without interrupting lively conversation around the table.',
    actionTip:
        'Keep the gesture light—two gentle taps on the table while offering a warm nod.',
  ),
  DailyEtiquetteFact(
    countryId: 'korea',
    countryName: 'South Korea',
    flag: '🇰🇷',
    topic: 'Dining Order',
    fact:
        'Wait for the eldest person at the table to lift their spoon first before starting a shared Korean meal.',
    whyItMatters:
        'Honoring age and seniority at the table reinforces harmony, patience, and family warmth.',
    actionTip:
        'Offer drinks to elders using both hands and keep your rice bowl resting on the table.',
  ),
  DailyEtiquetteFact(
    countryId: 'italy',
    countryName: 'Italy',
    flag: '🇮🇹',
    topic: 'Coffee Rhythm',
    fact:
        'Cappuccino is traditionally enjoyed in the morning; after lunch or dinner, locals typically order a quick espresso.',
    whyItMatters:
        'It reflects Italy’s deep appreciation for pacing, digestion, and seasonal culinary habits.',
    actionTip:
        'Try savoring a morning cappuccino at breakfast and an espresso after lunch.',
  ),
  DailyEtiquetteFact(
    countryId: 'morocco',
    countryName: 'Morocco',
    flag: '🇲🇦',
    topic: 'Mint Tea',
    fact:
        'Sweet mint tea poured from a height is a prized symbol of Moroccan hospitality—accepting the first glass shows gratitude.',
    whyItMatters:
        'Offering tea turns a casual stop or conversation into a welcoming moment of shared connection.',
    actionTip:
        'Accept the glass graciously and say "Shukran" before slowing down to enjoy it.',
  ),
  DailyEtiquetteFact(
    countryId: 'mexico',
    countryName: 'Mexico',
    flag: '🇲🇽',
    topic: 'Table Warmth',
    fact:
        'Saying "Buen provecho" to nearby diners when passing or leaving a table is a cherished everyday courtesy.',
    whyItMatters:
        'It spreads warmth and community spirit even among strangers sharing a restaurant.',
    actionTip:
        'Wish nearby guests "Provecho" with a friendly smile on your way to or from your seat.',
  ),
  DailyEtiquetteFact(
    countryId: 'usa',
    countryName: 'USA',
    flag: '🇺🇸',
    topic: 'Personal Space',
    fact:
        'Maintaining about an arm’s length of personal space and holding doors open for people behind you are standard everyday manners.',
    whyItMatters:
        'Comfortable spacing and small acts of consideration make busy public spaces feel friendly and relaxed.',
    actionTip:
        'Pause a moment to hold doors open and offer a quick "Excuse me" when moving past someone.',
  ),
];

DailyEtiquetteFact getDailyEtiquetteFact([DateTime? date]) {
  final now = date ?? DateTime.now();
  final startOfYear = DateTime(now.year, 1, 1);
  final dayOfYear = now.difference(startOfYear).inDays;
  return dailyEtiquetteFacts[dayOfYear % dailyEtiquetteFacts.length];
}

String formatTipDate([DateTime? date]) {
  final now = date ?? DateTime.now();
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${months[now.month - 1]} ${now.day}';
}
