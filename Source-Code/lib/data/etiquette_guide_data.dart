import 'package:flutter/material.dart';
import '../theme/etiqora_theme.dart';

class EtiquetteSituation {
  const EtiquetteSituation({
    required this.id,
    required this.filterLabel,
    required this.title,
    required this.summary,
    required this.icon,
    required this.accentColor,
    required this.whatToDo,
    required this.whatToAvoid,
    required this.quickTakeaway,
    required this.countries,
  });

  final String id;
  final String filterLabel;
  final String title;
  final String summary;
  final IconData icon;
  final Color accentColor;
  final List<String> whatToDo;
  final List<String> whatToAvoid;
  final String quickTakeaway;
  final String countries;
}

const List<EtiquetteSituation> etiquetteSituations = [
  EtiquetteSituation(
    id: 'greetings',
    filterLabel: 'Greetings',
    title: 'Greeting Someone New',
    summary:
        'A warm opening sets the tone for every interaction and shows immediate respect.',
    icon: Icons.waving_hand_outlined,
    accentColor: EtiqoraColors.heritageGold,
    whatToDo: [
      'Offer a greeting before asking for directions, menus, or help.',
      'Acknowledge elders or senior hosts first with extra warmth.',
      'Match the local gesture—such as a slight bow, Namaste, or handshake.',
    ],
    whatToAvoid: [
      'Do not rush straight into transactional questions without saying hello.',
      'Avoid using overly casual nicknames with someone you just met.',
      'Do not ignore personal space or lean in before reading body language.',
    ],
    quickTakeaway: 'When unsure, smile warmly, greet first, and follow your host’s lead.',
    countries: '🇯🇵 Japan · 🇮🇳 India · 🇫🇷 France · 🇰🇷 South Korea',
  ),
  EtiquetteSituation(
    id: 'dining',
    filterLabel: 'Dining',
    title: 'Dining as a Guest',
    summary:
        'Shared meals celebrate gratitude, hospitality, and togetherness across cultures.',
    icon: Icons.restaurant_outlined,
    accentColor: EtiqoraColors.terracotta,
    whatToDo: [
      'Wait for the host or eldest guest to begin before eating.',
      'Try a little of the dishes offered to honor your host’s effort.',
      'Express gratitude before or after the meal in the local phrase if you know it.',
    ],
    whatToAvoid: [
      'Never stick chopsticks upright in a bowl of rice.',
      'Do not wave or snap your fingers to call a server.',
      'Avoid criticizing unfamiliar flavors or refusing hospitality harshly.',
    ],
    quickTakeaway: 'Patience and gratitude at the table always leave a warm impression.',
    countries: '🇨🇳 China · 🇮🇹 Italy · 🇯🇵 Japan · 🇲🇽 Mexico',
  ),
  EtiquetteSituation(
    id: 'sacred',
    filterLabel: 'Sacred',
    title: 'Visiting Sacred Places',
    summary:
        'Temples, mosques, shrines, and churches are active spaces of faith and quiet reflection.',
    icon: Icons.account_balance_outlined,
    accentColor: EtiqoraColors.midnightInk,
    whatToDo: [
      'Dress modestly, covering shoulders and knees when entering religious sites.',
      'Remove shoes where signs or locals indicate before stepping inside.',
      'Keep your voice soft and step aside for people who are praying.',
    ],
    whatToAvoid: [
      'Do not take flash photos or pose playfully in front of sacred altars.',
      'Avoid entering restricted worship areas unless clearly open to visitors.',
      'Do not wear hats, loud attire, or muddy outdoor footwear indoors.',
    ],
    quickTakeaway: 'Treat every sacred place with the quiet reverence you would offer a friend’s sanctuary.',
    countries: '🇮🇳 India · 🇲🇦 Morocco · 🇯🇵 Japan · 🇮🇹 Italy',
  ),
  EtiquetteSituation(
    id: 'homes',
    filterLabel: 'Homes',
    title: 'Entering Someone’s Home',
    summary:
        'Being invited inside is a meaningful gesture of trust and personal warmth.',
    icon: Icons.home_outlined,
    accentColor: EtiqoraColors.deepSage,
    whatToDo: [
      'Check if shoes should be removed at the doorway before walking in.',
      'Bring a small thoughtful gift like tea, pastries, fruit, or flowers.',
      'Accept water or tea graciously when offered by your host.',
    ],
    whatToAvoid: [
      'Do not arrive dramatically early or keep your host waiting silently.',
      'Avoid wandering into private rooms without being invited.',
      'Do not leave without warmly thanking your host for their time.',
    ],
    quickTakeaway: 'A small gesture of care at the doorstep honors the generosity inside.',
    countries: '🇯🇵 Japan · 🇲🇦 Morocco · 🇮🇳 India · 🇰🇷 South Korea',
  ),
  EtiquetteSituation(
    id: 'gifts',
    filterLabel: 'Gifts',
    title: 'Giving & Receiving Gifts',
    summary:
        'How a gift is presented often matters just as much as what is inside.',
    icon: Icons.card_giftcard_outlined,
    accentColor: Color(0xFF6B5344),
    whatToDo: [
      'Use both hands when offering or accepting a gift in formal settings.',
      'Wrap gifts neatly and include a simple message of appreciation.',
      'Follow your host’s lead on whether to open the gift right away or later.',
    ],
    whatToAvoid: [
      'Avoid gifting items with unlucky symbolism (such as clocks in China).',
      'Do not hand gifts carelessly with only the left hand where frowned upon.',
      'Avoid comparing prices or making the gesture feel transactional.',
    ],
    quickTakeaway: 'Thoughtfulness and presentation turn even a modest gift into a treasure.',
    countries: '🇨🇳 China · 🇯🇵 Japan · 🇰🇷 South Korea · 🇲🇽 Mexico',
  ),
  EtiquetteSituation(
    id: 'public',
    filterLabel: 'Public',
    title: 'Public Spaces & Transit',
    summary:
        'Shared streets, trains, and queues run smoothly when everyone practices quiet consideration.',
    icon: Icons.train_outlined,
    accentColor: Color(0xFF3E5C76),
    whatToDo: [
      'Queue patiently and let passengers exit trains or elevators first.',
      'Keep phone notifications muted and voices gentle in crowded spaces.',
      'Hold doors open and respect everyone’s personal space.',
    ],
    whatToAvoid: [
      'Do not cut lines or block walkways while checking your phone.',
      'Avoid playing loud audio or taking speakerphone calls on transit.',
      'Do not eat messy food on quiet commuter trains where prohibited.',
    ],
    quickTakeaway: 'Small acts of awareness make shared cities calmer and kinder for all.',
    countries: '🇯🇵 Japan · 🇺🇸 USA · 🇫🇷 France · 🇰🇷 South Korea',
  ),
];
