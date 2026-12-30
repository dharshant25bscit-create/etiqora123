import 'package:flutter/material.dart';
import '../theme/etiqora_theme.dart';

class CategoryCountryExample {
  const CategoryCountryExample({
    required this.country,
    required this.flag,
    required this.insight,
  });

  final String country;
  final String flag;
  final String insight;
}

class CulturalCategory {
  const CulturalCategory({
    required this.id,
    required this.title,
    required this.shortLabel,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.color,
    required this.respectTip,
    required this.examples,
  });

  final String id;
  final String title;
  final String shortLabel;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color color;
  final String respectTip;
  final List<CategoryCountryExample> examples;
}

const List<CulturalCategory> culturalCategories = [
  CulturalCategory(
    id: 'greetings',
    title: 'Greetings',
    shortLabel: 'Greetings',
    subtitle: 'Bows, handshakes & warm openings',
    description:
        'First impressions carry deep meaning around the world. Learn how traditional gestures, tone, and titles signal warmth and respect.',
    icon: Icons.waving_hand_outlined,
    color: EtiqoraColors.heritageGold,
    respectTip:
        'Pause to offer a greeting before jumping into requests, directions, or business.',
    examples: [
      CategoryCountryExample(
        country: 'Japan',
        flag: '🇯🇵',
        insight: 'A gentle bow (ojigi) accompanies "Konnichiwa" to show respect.',
      ),
      CategoryCountryExample(
        country: 'India',
        flag: '🇮🇳',
        insight: 'Press palms together in Namaste at heart level to honor guests.',
      ),
      CategoryCountryExample(
        country: 'France',
        flag: '🇫🇷',
        insight: 'Always open with "Bonjour" or "Bonsoir" when entering shops.',
      ),
      CategoryCountryExample(
        country: 'South Korea',
        flag: '🇰🇷',
        insight: 'Offer a slight bow with "Annyeonghaseyo" when greeting elders.',
      ),
    ],
  ),
  CulturalCategory(
    id: 'food_etiquette',
    title: 'Food Etiquette',
    shortLabel: 'Food',
    subtitle: 'Dining rituals & table manners',
    description:
        'Shared meals reveal a culture’s heart. Understand utensils, seating order, gratitude phrases, and hosting generosity.',
    icon: Icons.restaurant_outlined,
    color: EtiqoraColors.terracotta,
    respectTip:
        'Wait for the host or eldest guest to begin eating before picking up your utensils.',
    examples: [
      CategoryCountryExample(
        country: 'China',
        flag: '🇨🇳',
        insight: 'Never leave chopsticks upright in rice; share from the center table.',
      ),
      CategoryCountryExample(
        country: 'Italy',
        flag: '🇮🇹',
        insight: 'Savor slow multi-course meals and enjoy cappuccino in the morning.',
      ),
      CategoryCountryExample(
        country: 'Japan',
        flag: '🇯🇵',
        insight: 'Say "Itadakimasu" before dining and avoid passing food chopstick to chopstick.',
      ),
      CategoryCountryExample(
        country: 'USA',
        flag: '🇺🇸',
        insight: 'Tipping 15–20% for table service at sit-down restaurants is customary.',
      ),
    ],
  ),
  CulturalCategory(
    id: 'clothing',
    title: 'Clothing',
    shortLabel: 'Clothing',
    subtitle: 'Modesty, attire & heritage dress',
    description:
        'Traditional and everyday attire reflects climate, artistry, and respect for occasions and sacred spaces.',
    icon: Icons.checkroom_outlined,
    color: Color(0xFF6B5344),
    respectTip:
        'Carry a light scarf or shawl when traveling so you can cover shoulders in sacred places.',
    examples: [
      CategoryCountryExample(
        country: 'India',
        flag: '🇮🇳',
        insight: 'Dress modestly when visiting temples and admire regional handloom weaves.',
      ),
      CategoryCountryExample(
        country: 'Morocco',
        flag: '🇲🇦',
        insight: 'Modest, breathable attire is appreciated in historic medinas and towns.',
      ),
      CategoryCountryExample(
        country: 'Japan',
        flag: '🇯🇵',
        insight: 'Kimono and yukata are worn for festivals, ceremonies, and ryokan stays.',
      ),
      CategoryCountryExample(
        country: 'South Korea',
        flag: '🇰🇷',
        insight: 'Hanbok celebrates grace and seasonal colors during holidays and weddings.',
      ),
    ],
  ),
  CulturalCategory(
    id: 'festivals',
    title: 'Festivals',
    shortLabel: 'Festivals',
    subtitle: 'Seasonal joy & shared heritage',
    description:
        'From lantern-lit nights to harvest feasts, festivals preserve memory, gratitude, and community celebration.',
    icon: Icons.celebration_outlined,
    color: EtiqoraColors.deepSage,
    respectTip:
        'Join celebrations with curiosity and avoid treating sacred altars or rites as photo props.',
    examples: [
      CategoryCountryExample(
        country: 'India',
        flag: '🇮🇳',
        insight: 'Diwali illuminates homes with clay lamps, rangoli, and shared sweets.',
      ),
      CategoryCountryExample(
        country: 'Mexico',
        flag: '🇲🇽',
        insight: 'Día de los Muertos honors loved ones with marigolds and vibrant ofrendas.',
      ),
      CategoryCountryExample(
        country: 'China',
        flag: '🇨🇳',
        insight: 'Lunar New Year unites families with lanterns, feasts, and red envelopes.',
      ),
      CategoryCountryExample(
        country: 'South Korea',
        flag: '🇰🇷',
        insight: 'Chuseok celebrates the harvest with ancestral remembrance and songpyeon.',
      ),
    ],
  ),
  CulturalCategory(
    id: 'communication',
    title: 'Communication',
    shortLabel: 'Speaking',
    subtitle: 'Tone, silence & directness',
    description:
        'Cultures balance directness, humility, body language, and silence differently. Listening closely builds effortless rapport.',
    icon: Icons.chat_bubble_outline_rounded,
    color: Color(0xFF3E5C76),
    respectTip:
        'Match the local volume and pace of conversation, especially in transit and restaurants.',
    examples: [
      CategoryCountryExample(
        country: 'USA',
        flag: '🇺🇸',
        insight: 'Friendly small talk, steady eye contact, and polite directness are valued.',
      ),
      CategoryCountryExample(
        country: 'Japan',
        flag: '🇯🇵',
        insight: 'Subtle indirect phrasing and quiet pauses help preserve group harmony.',
      ),
      CategoryCountryExample(
        country: 'France',
        flag: '🇫🇷',
        insight: 'Use the formal "vous" with strangers until invited to switch to "tu."',
      ),
      CategoryCountryExample(
        country: 'South Korea',
        flag: '🇰🇷',
        insight: 'Polite speech levels show respect for age and social relationships.',
      ),
    ],
  ),
  CulturalCategory(
    id: 'family_traditions',
    title: 'Family Traditions',
    shortLabel: 'Family',
    subtitle: 'Elders, lineage & gatherings',
    description:
        'Across regions, family rituals anchor identity through respect for elders, shared meals, and milestone ceremonies.',
    icon: Icons.family_restroom_outlined,
    color: Color(0xFF8C5A44),
    respectTip:
        'Greet elders first and speak warmly about hosts’ family hospitality.',
    examples: [
      CategoryCountryExample(
        country: 'China',
        flag: '🇨🇳',
        insight: 'Filial respect shapes reunions, seating honor, and shared celebrations.',
      ),
      CategoryCountryExample(
        country: 'Italy',
        flag: '🇮🇹',
        insight: 'Sunday family lunches bring generations together around heirloom recipes.',
      ),
      CategoryCountryExample(
        country: 'Mexico',
        flag: '🇲🇽',
        insight: 'Extended family bonds shine during birthdays, meals, and remembrance days.',
      ),
      CategoryCountryExample(
        country: 'India',
        flag: '🇮🇳',
        insight: 'Seeking blessings from elders remains a treasured expression of love.',
      ),
    ],
  ),
  CulturalCategory(
    id: 'religion',
    title: 'Religion',
    shortLabel: 'Religion',
    subtitle: 'Sacred spaces & spiritual rites',
    description:
        'Understanding local beliefs and sanctuary etiquette ensures you visit temples, mosques, churches, and shrines reverently.',
    icon: Icons.account_balance_outlined,
    color: EtiqoraColors.midnightInk,
    respectTip:
        'Keep voices soft, follow signage on photography, and remove shoes where requested.',
    examples: [
      CategoryCountryExample(
        country: 'Morocco',
        flag: '🇲🇦',
        insight: 'During Ramadan, avoid eating or drinking publicly during daylight hours.',
      ),
      CategoryCountryExample(
        country: 'India',
        flag: '🇮🇳',
        insight: 'Remove footwear before entering temples, mosques, and gurdwaras.',
      ),
      CategoryCountryExample(
        country: 'Japan',
        flag: '🇯🇵',
        insight: 'Rinse hands gently at the purification fountain before entering a shrine.',
      ),
      CategoryCountryExample(
        country: 'Italy',
        flag: '🇮🇹',
        insight: 'Dress respectfully when touring historic cathedrals and basilicas.',
      ),
    ],
  ),
  CulturalCategory(
    id: 'social_behavior',
    title: 'Social Behavior',
    shortLabel: 'Social',
    subtitle: 'Queuing, space & public grace',
    description:
        'Everyday civic habits—personal space, punctuality, gift giving, and courtesy—create welcoming shared spaces.',
    icon: Icons.groups_outlined,
    color: Color(0xFF4F6D7A),
    respectTip:
        'Observe how locals queue, greet staff, and share public seating, then follow their lead.',
    examples: [
      CategoryCountryExample(
        country: 'Japan',
        flag: '🇯🇵',
        insight: 'Keep phones silent on trains and queue neatly along platform markings.',
      ),
      CategoryCountryExample(
        country: 'USA',
        flag: '🇺🇸',
        insight: 'Hold doors open and respect roughly an arm’s length of personal space.',
      ),
      CategoryCountryExample(
        country: 'Morocco',
        flag: '🇲🇦',
        insight: 'Enjoy unhurried warmth and friendly respect during market conversations.',
      ),
      CategoryCountryExample(
        country: 'France',
        flag: '🇫🇷',
        insight: 'Keep voices conversational in cafés and never snap fingers for service.',
      ),
    ],
  ),
];
