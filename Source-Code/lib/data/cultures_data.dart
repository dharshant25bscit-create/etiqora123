import 'package:flutter/material.dart';
import '../models/country_culture.dart';

const List<String> cultureRegions = [
  'All',
  'Asia',
  'Europe',
  'Africa',
  'Americas',
];

const List<CountryCulture> sampleCultures = [
  CountryCulture(
    id: 'japan',
    name: 'Japan',
    region: 'Asia',
    capital: 'Tokyo',
    flag: '🇯🇵',
    tagline: 'Grace, harmony, and mindful respect',
    overview:
        'Japanese culture weaves ancient Shinto and Buddhist sensibilities into modern daily life. Small gestures of consideration—bowing, punctuality, and care for shared spaces—express deep respect for others.',
    accentColor: Color(0xFFB3443C),
    greeting: 'Konnichiwa (こんにちは)',
    greetingMeaning: 'A polite daytime greeting accompanied by a gentle bow.',
    etiquette: [
      EtiquetteNote(
        title: 'Bowing (Ojigi)',
        description:
            'A slight bow works for casual greetings, while deeper bows convey gratitude, apology, or formal respect.',
        icon: Icons.accessibility_new_rounded,
      ),
      EtiquetteNote(
        title: 'Removing Shoes',
        description:
            'Always remove outdoor shoes at the genkan entryway of homes, ryokans, and traditional restaurants.',
        icon: Icons.door_front_door_outlined,
      ),
      EtiquetteNote(
        title: 'Business Cards (Meishi)',
        description:
            'Present and receive cards with both hands, pause to read them respectfully, and never fold or pocket them casually.',
        icon: Icons.badge_outlined,
      ),
    ],
    traditions: [
      EtiquetteNote(
        title: 'Tea Ceremony (Chanoyu)',
        description:
            'A meditative ritual celebrating harmony, respect, purity, and tranquility through the mindful preparation of matcha.',
        icon: Icons.emoji_food_beverage_outlined,
      ),
      EtiquetteNote(
        title: 'Hanami (Cherry Blossom Viewing)',
        description:
            'Each spring, communities gather beneath blooming sakura trees to reflect on fleeting beauty and renewal.',
        icon: Icons.local_florist_outlined,
      ),
    ],
    customs: [
      EtiquetteNote(
        title: 'Chopstick Etiquette',
        description:
            'Never stick chopsticks upright in a bowl of rice or pass food directly from chopstick to chopstick.',
        icon: Icons.restaurant_outlined,
      ),
      EtiquetteNote(
        title: 'Quiet Public Transit',
        description:
            'Keep phones on silent and avoid loud conversations on trains and subways to preserve shared calm.',
        icon: Icons.train_outlined,
      ),
    ],
    heritage: [
      EtiquetteNote(
        title: 'Kyoto Historic Temples',
        description:
            'Over a thousand Buddhist temples and Shinto shrines preserve timber architecture, moss gardens, and seasonal rites.',
        icon: Icons.temple_buddhist_outlined,
      ),
      EtiquetteNote(
        title: 'Traditional Crafts (Kogei)',
        description:
            'Centuries-old arts like lacquerware, indigo dyeing, and ceramics reflect devotion to patience and imperfection.',
        icon: Icons.palette_outlined,
      ),
    ],
    dos: [
      'Say "Itadakimasu" before eating to express gratitude.',
      'Arrive a few minutes early for appointments and trains.',
      'Queue patiently and stand on the designated escalator side.',
    ],
    donts: [
      'Do not tip at restaurants or taxis—it is not customary.',
      'Avoid eating or drinking while walking on busy streets.',
      'Do not enter a hot spring (onsen) before thoroughly rinsing.',
    ],
  ),
  CountryCulture(
    id: 'india',
    name: 'India',
    region: 'Asia',
    capital: 'New Delhi',
    flag: '🇮🇳',
    tagline: 'Living heritage, warmth, and timeless hospitality',
    overview:
        'Rooted in the philosophy of "Atithi Devo Bhava" (the guest is divine), India celebrates extraordinary diversity in language, cuisine, textiles, music, and spiritual traditions across every state.',
    accentColor: Color(0xFFC27D38),
    greeting: 'Namaste (नमस्ते)',
    greetingMeaning: 'Palms pressed together at the heart—honoring the light within you.',
    etiquette: [
      EtiquetteNote(
        title: 'Greeting Elders',
        description:
            'A warm Namaste with palms together is universally respectful; younger relatives may touch elders’ feet for blessings.',
        icon: Icons.volunteer_activism_outlined,
      ),
      EtiquetteNote(
        title: 'Sacred Spaces',
        description:
            'Remove footwear before entering temples, mosques, and gurdwaras, and dress modestly covering shoulders and knees.',
        icon: Icons.account_balance_outlined,
      ),
      EtiquetteNote(
        title: 'Right-Hand Custom',
        description:
            'Use your right hand when giving or receiving gifts, food, or money as a traditional mark of courtesy.',
        icon: Icons.pan_tool_alt_outlined,
      ),
    ],
    traditions: [
      EtiquetteNote(
        title: 'Diwali Festival of Lights',
        description:
            'Clay lamps (diyas), rangoli art, and shared sweets symbolize the triumph of light over darkness and joy over sorrow.',
        icon: Icons.light_mode_outlined,
      ),
      EtiquetteNote(
        title: 'Classical Music & Dance',
        description:
            'Forms like Bharatanatyam, Kathak, and Hindustani ragas preserve storytelling passed across generations.',
        icon: Icons.music_note_outlined,
      ),
    ],
    customs: [
      EtiquetteNote(
        title: 'Sharing Meals',
        description:
            'Hospitality is generous—hosts often insist guests take seconds. Eating traditional meals with the right hand is common.',
        icon: Icons.dining_outlined,
      ),
      EtiquetteNote(
        title: 'Hospitality Rituals',
        description:
            'Guests are customarily offered water, chai, or sweets immediately upon arrival in a home.',
        icon: Icons.coffee_outlined,
      ),
    ],
    heritage: [
      EtiquetteNote(
        title: 'Stepwells & Palaces',
        description:
            'Intricate stone stepwells, forts, and marble monuments showcase centuries of astronomy, engineering, and artistry.',
        icon: Icons.castle_outlined,
      ),
      EtiquetteNote(
        title: 'Handloom Textiles',
        description:
            'From Banarasi silk to block-printed cotton, regional weaving clusters sustain living heritage crafts.',
        icon: Icons.texture_outlined,
      ),
    ],
    dos: [
      'Accept tea or water warmly when visiting someone’s home.',
      'Ask before photographing people or inside places of worship.',
      'Carry a light scarf or shawl when visiting religious sites.',
    ],
    donts: [
      'Avoid pointing your feet at elders, altars, or sacred texts.',
      'Do not hand gifts or food solely with the left hand.',
      'Avoid overly revealing attire inside temples and rural towns.',
    ],
  ),
  CountryCulture(
    id: 'morocco',
    name: 'Morocco',
    region: 'Africa',
    capital: 'Rabat',
    flag: '🇲🇦',
    tagline: 'Lantern-lit hospitality and artisan craftsmanship',
    overview:
        'Blending Amazigh, Arab, and Mediterranean influences, Moroccan culture prizes generosity, family ties, aromatic tea rituals, and breathtaking geometric art preserved in historic medinas.',
    accentColor: Color(0xFF4A6B5D),
    greeting: 'As-salamu alaykum (السلام عليكم)',
    greetingMeaning: 'Peace be upon you—often followed by placing a hand over the heart.',
    etiquette: [
      EtiquetteNote(
        title: 'Warm Introductions',
        description:
            'Take time to ask about health and family before moving into business or practical conversation.',
        icon: Icons.handshake_outlined,
      ),
      EtiquetteNote(
        title: 'Mint Tea Ceremony',
        description:
            'Sweet mint tea poured from a height symbolizes hospitality; declining it politely should be done sparingly.',
        icon: Icons.emoji_food_beverage_outlined,
      ),
    ],
    traditions: [
      EtiquetteNote(
        title: 'Communal Couscous',
        description:
            'On Fridays, families gather around a single earthenware dish of couscous shared with warmth and conversation.',
        icon: Icons.rice_bowl_outlined,
      ),
      EtiquetteNote(
        title: 'Souk Artisanship',
        description:
            'Markets celebrate leatherwork, brass lanterns, and hand-knotted rugs traded through friendly bargaining.',
        icon: Icons.storefront_outlined,
      ),
    ],
    customs: [
      EtiquetteNote(
        title: 'Modest Dress',
        description:
            'Dressing modestly, especially in old medinas and smaller towns, demonstrates respect for local values.',
        icon: Icons.checkroom_outlined,
      ),
      EtiquetteNote(
        title: 'Ramadan Rhythm',
        description:
            'During Ramadan, avoid eating, drinking, or smoking in public during daylight hours out of consideration.',
        icon: Icons.nights_stay_outlined,
      ),
    ],
    heritage: [
      EtiquetteNote(
        title: 'Zellij Tilework & Riads',
        description:
            'Hand-chiseled geometric mosaics frame serene courtyard homes designed to welcome light and breeze.',
        icon: Icons.grid_view_rounded,
      ),
    ],
    dos: [
      'Use "Shukran" (thank you) and greet shopkeepers before browsing.',
      'Accept the first glass of mint tea when invited into a shop or home.',
      'Remove shoes when entering a host’s carpeted living room.',
    ],
    donts: [
      'Do not photograph locals without asking permission first.',
      'Avoid rushing through greetings or negotiations aggressively.',
      'Do not enter non-tourist mosques unless explicitly permitted.',
    ],
  ),
  CountryCulture(
    id: 'italy',
    name: 'Italy',
    region: 'Europe',
    capital: 'Rome',
    flag: '🇮🇹',
    tagline: 'Artistic legacy, slow dining, and la dolce vita',
    overview:
        'Italian life celebrates beauty in everyday moments—unhurried meals around a family table, expressive conversation, neighborhood paseos, and living alongside millennia of architecture and art.',
    accentColor: Color(0xFF3E5C76),
    greeting: 'Buongiorno / Buonasera',
    greetingMeaning: 'Good morning or good evening—warmly expected when entering shops.',
    etiquette: [
      EtiquetteNote(
        title: 'Entering Shops',
        description:
            'Always greet the shopkeeper with "Buongiorno" or "Buonasera" when stepping inside, and say "Arrivederci" when leaving.',
        icon: Icons.store_outlined,
      ),
      EtiquetteNote(
        title: 'Bella Figura',
        description:
            'Making a good impression through thoughtful grooming, calm manners, and polite expression is widely valued.',
        icon: Icons.auto_awesome_outlined,
      ),
    ],
    traditions: [
      EtiquetteNote(
        title: 'La Passeggiata',
        description:
            'In the early evening, locals stroll through piazzas to greet neighbors, unwind, and enjoy community life.',
        icon: Icons.directions_walk_rounded,
      ),
      EtiquetteNote(
        title: 'Sunday Family Lunch',
        description:
            'Multi-course meals stretch across the afternoon, celebrating regional recipes passed down through generations.',
        icon: Icons.restaurant_menu_outlined,
      ),
    ],
    customs: [
      EtiquetteNote(
        title: 'Coffee Culture',
        description:
            'Cappuccino is typically enjoyed in the morning; espresso is ordered after meals, often standing at the bar.',
        icon: Icons.local_cafe_outlined,
      ),
      EtiquetteNote(
        title: 'Respecting Dining Pace',
        description:
            'Wait for everyone to be served before starting, and expect the bill only when you politely request "Il conto, per favore."',
        icon: Icons.schedule_outlined,
      ),
    ],
    heritage: [
      EtiquetteNote(
        title: 'Renaissance Piazzas',
        description:
            'Cities like Florence, Rome, and Venice preserve frescoes, marble fountains, and opera traditions in open public view.',
        icon: Icons.museum_outlined,
      ),
    ],
    dos: [
      'Greet staff when entering boutiques, bakeries, and cafés.',
      'Dress neatly when visiting cathedrals and historic churches.',
      'Learn a few words like "Per favore" and "Grazie."',
    ],
    donts: [
      'Avoid asking for extra cheese on traditional seafood pasta.',
      'Do not rush servers to bring the bill before you ask.',
      'Avoid sitting on historic church steps to eat snacks.',
    ],
  ),
  CountryCulture(
    id: 'mexico',
    name: 'Mexico',
    region: 'Americas',
    capital: 'Mexico City',
    flag: '🇲🇽',
    tagline: 'Vibrant memory, family warmth, and bold artistry',
    overview:
        'Mexican culture radiates warmth, color, and deep respect for ancestry. Indigenous Mesoamerican roots merge with Spanish colonial artistry in festivals, music, textiles, and UNESCO-recognized cuisine.',
    accentColor: Color(0xFFA8553F),
    greeting: '¡Buenos días! / Mucho gusto',
    greetingMeaning: 'Warm polite greetings are central to welcoming conversation.',
    etiquette: [
      EtiquetteNote(
        title: 'Polite Openings',
        description:
            'Always open requests and questions with a greeting before asking for directions, menus, or assistance.',
        icon: Icons.chat_bubble_outline_rounded,
      ),
      EtiquetteNote(
        title: 'Saying "Provecho"',
        description:
            'It is warm and customary to wish nearby diners "Buen provecho" when entering or leaving a dining table.',
        icon: Icons.dining_outlined,
      ),
    ],
    traditions: [
      EtiquetteNote(
        title: 'Día de los Muertos',
        description:
            'Families build vibrant ofrendas with marigolds, candles, and favorite foods to honor loved ones with joyful remembrance.',
        icon: Icons.celebration_outlined,
      ),
      EtiquetteNote(
        title: 'Folkloric Music',
        description:
            'Mariachi, marimba, and regional dances keep community storytelling vibrant across plazas and celebrations.',
        icon: Icons.music_note_outlined,
      ),
    ],
    customs: [
      EtiquetteNote(
        title: 'Warm Hospitality',
        description:
            'Bringing a small gift such as pastries or flowers when invited to a home is deeply appreciated.',
        icon: Icons.card_giftcard_outlined,
      ),
    ],
    heritage: [
      EtiquetteNote(
        title: 'Ancient Pyramids & Plazas',
        description:
            'Sites from Teotihuacán to Oaxaca reflect astronomical precision, ceramics, and living indigenous languages.',
        icon: Icons.landscape_outlined,
      ),
    ],
    dos: [
      'Use "usted" when speaking formally with elders or new acquaintances.',
      'Try regional market dishes made with heirloom corn and cacao.',
      'Wish others "provecho" when passing a table at mealtime.',
    ],
    donts: [
      'Do not skip greetings and jump straight into transactional requests.',
      'Avoid treating sacred Día de los Muertos altars as props.',
      'Do not forget to say "con permiso" when stepping past someone.',
    ],
  ),
  CountryCulture(
    id: 'france',
    name: 'France',
    region: 'Europe',
    capital: 'Paris',
    flag: '🇫🇷',
    tagline: 'Refined courtesy, culinary craft, and timeless elegance',
    overview:
        'French etiquette balances warmth with thoughtful formality. Beginning every interaction with a clear "Bonjour," savoring unhurried meals, and appreciating art and literature define the rhythm of daily life.',
    accentColor: Color(0xFF2B4162),
    greeting: 'Bonjour / Bonsoir',
    greetingMeaning: 'The golden key to polite communication before any request.',
    etiquette: [
      EtiquetteNote(
        title: 'The "Bonjour" Rule',
        description:
            'Always greet staff, neighbors, and clerks with "Bonjour" (or "Bonsoir" in the evening) before asking a question.',
        icon: Icons.waving_hand_outlined,
      ),
      EtiquetteNote(
        title: 'Formal "Vous"',
        description:
            'Use the polite "vous" form with strangers, elders, and professionals until invited to use the familiar "tu."',
        icon: Icons.record_voice_over_outlined,
      ),
    ],
    traditions: [
      EtiquetteNote(
        title: 'Art of the Table',
        description:
            'Meals are structured moments to gather, converse, and appreciate bread, cheese, and seasonal produce together.',
        icon: Icons.local_dining_outlined,
      ),
      EtiquetteNote(
        title: 'Salon & Café Life',
        description:
            'Sidewalk cafés serve as welcoming spaces for reading, debate, and observing the rhythm of the city.',
        icon: Icons.coffee_maker_outlined,
      ),
    ],
    customs: [
      EtiquetteNote(
        title: 'Table Manners',
        description:
            'Rest wrists lightly on the table edge rather than your lap, and place bread directly on the table beside your plate.',
        icon: Icons.flatware_outlined,
      ),
    ],
    heritage: [
      EtiquetteNote(
        title: 'Châteaux & Galleries',
        description:
            'Gothic cathedrals, Impressionist museums, and historic bakeries celebrate centuries of craftsmanship and inquiry.',
        icon: Icons.apartment_outlined,
      ),
    ],
    dos: [
      'Say "Bonjour, Madame/Monsieur" when entering any boutique.',
      'Keep your voice calm and conversational in restaurants and metros.',
      'Bring chocolates, flowers, or a thoughtful treat when visiting a home.',
    ],
    donts: [
      'Avoid asking for assistance before offering a greeting.',
      'Do not wave or snap fingers to get a server’s attention.',
      'Avoid cutting cheese wedges carelessly—follow the shape of the piece.',
    ],
  ),
];
