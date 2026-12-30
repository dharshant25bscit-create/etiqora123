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
    culturalExamples: [
      EtiquetteNote(
        title: 'Visiting a Home',
        description:
            'Bring a neatly wrapped gift (omiyage), remove shoes facing inward, then neatly turn them toward the door.',
        icon: Icons.home_outlined,
      ),
      EtiquetteNote(
        title: 'Ending a Meal',
        description:
            'Say "Gochisosama deshita" to thank the chef and host for the care put into the meal.',
        icon: Icons.favorite_outline_rounded,
      ),
    ],
    interestingFacts: [
      'Japan has over 200 traditional etiquette terms connected to bowing angles and contexts.',
      'Punctuality is so valued that rail companies issue official delay certificates for trains arriving minutes late.',
      'Kintsugi repairs broken pottery with gold lacquer, honoring imperfection as part of an object’s story.',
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
    culturalExamples: [
      EtiquetteNote(
        title: 'Arriving as a Guest',
        description:
            'Hosts greet visitors with chai, sweets, or water immediately—accepting even a small sip honors their hospitality.',
        icon: Icons.emoji_food_beverage_outlined,
      ),
      EtiquetteNote(
        title: 'Festive Visiting',
        description:
            'During Diwali or weddings, wearing vibrant traditional attire or bringing dry fruits is warmly appreciated.',
        icon: Icons.card_giftcard_outlined,
      ),
    ],
    interestingFacts: [
      'India is home to more than 22 officially recognized languages and hundreds of regional culinary traditions.',
      'The ancient Sanskrit phrase "Atithi Devo Bhava" literally means "The guest is God."',
      'Rangoli floor patterns made with rice flour and petals welcome prosperity and positive energy at thresholds.',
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
    culturalExamples: [
      EtiquetteNote(
        title: 'Pouring Mint Tea',
        description:
            'Hosts pour tea from high above to create a delicate froth—a sign of respect and warmth for the guest.',
        icon: Icons.local_cafe_outlined,
      ),
    ],
    interestingFacts: [
      'The historic medina of Fes is one of the world’s largest car-free urban areas.',
      'Moroccan zellij tilework uses hand-cut ceramic pieces arranged in intricate geometric star patterns.',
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
    culturalExamples: [
      EtiquetteNote(
        title: 'Ordering Espresso',
        description:
            'Join locals standing at the café counter for a quick espresso and a polite "Grazie" to the barista.',
        icon: Icons.local_cafe_outlined,
      ),
    ],
    interestingFacts: [
      'Italy has more UNESCO World Heritage Sites than any other country in the world.',
      'Regional pasta shapes evolved over centuries to pair perfectly with local sauces and olive oils.',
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
    culturalExamples: [
      EtiquetteNote(
        title: 'Saying "Con Permiso"',
        description:
            'When walking past a seated diner or through a crowded aisle, say "con permiso" as a polite courtesy.',
        icon: Icons.directions_walk_rounded,
      ),
    ],
    interestingFacts: [
      'Traditional Mexican cuisine is recognized by UNESCO as Intangible Cultural Heritage of Humanity.',
      'Cacao was treasured by ancient Mesoamerican cultures long before chocolate spread worldwide.',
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
    culturalExamples: [
      EtiquetteNote(
        title: 'Entering a Bakery',
        description:
            'Greet the baker with "Bonjour, Madame/Monsieur" before ordering a baguette, and close with "Merci, bonne journée!"',
        icon: Icons.bakery_dining_outlined,
      ),
    ],
    interestingFacts: [
      'France’s gastronomic meal tradition is honored by UNESCO for celebrating togetherness and pacing.',
      'Saying "Bonjour" is widely regarded as an essential act of mutual recognition.',
    ],
  ),
  CountryCulture(
    id: 'china',
    name: 'China',
    region: 'Asia',
    capital: 'Beijing',
    flag: '🇨🇳',
    tagline: 'Harmony, ancestral respect, and culinary unity',
    overview:
        'Rooted in millennia of Confucian, Daoist, and Buddhist thought, Chinese culture places deep value on family harmony, respect for elders, thoughtful hospitality, and sharing abundant meals around a round table.',
    accentColor: Color(0xFF9E2A2B),
    greeting: 'Nǐ hǎo (你好)',
    greetingMeaning: 'A polite greeting; address elders or leaders formally with their title.',
    etiquette: [
      EtiquetteNote(
        title: 'Respecting Elders',
        description:
            'Greet the oldest or most senior person first, and wait for elders to begin eating before picking up your chopsticks.',
        icon: Icons.elderly_outlined,
      ),
      EtiquetteNote(
        title: 'Receiving with Both Hands',
        description:
            'Use both hands when offering or accepting business cards, gifts, and teacups as a gesture of sincerity.',
        icon: Icons.pan_tool_alt_outlined,
      ),
    ],
    traditions: [
      EtiquetteNote(
        title: 'Lunar New Year',
        description:
            'Families reunite for festive dinners, lantern displays, and red envelopes symbolizing blessings and renewal.',
        icon: Icons.celebration_outlined,
      ),
      EtiquetteNote(
        title: 'Tea Culture',
        description:
            'Refill others’ teacups before your own; tapping two fingers gently on the table silently expresses thanks.',
        icon: Icons.emoji_food_beverage_outlined,
      ),
    ],
    customs: [
      EtiquetteNote(
        title: 'Round Table Sharing',
        description:
            'Dishes are shared from the center Lazy Susan; try a little of what hosts recommend to honor their generosity.',
        icon: Icons.restaurant_outlined,
      ),
    ],
    heritage: [
      EtiquetteNote(
        title: 'Calligraphy & Classical Gardens',
        description:
            'Ink brushwork, porcelain, and Suzhou gardens celebrate balance between nature, poetry, and human craft.',
        icon: Icons.brush_outlined,
      ),
    ],
    dos: [
      'Offer and receive gifts and cards with both hands.',
      'Address elders and hosts with polite titles first.',
      'Wait for the host or eldest guest to start the meal.',
    ],
    donts: [
      'Never stick chopsticks upright into a bowl of rice.',
      'Avoid gifting clocks or sharp objects, which carry unlucky symbolism.',
      'Do not point directly at people with chopsticks or fingers.',
    ],
    culturalExamples: [
      EtiquetteNote(
        title: 'Thanking for Tea',
        description:
            'When someone refills your teacup, gently tap two fingers on the table beside your cup to say thank you silently.',
        icon: Icons.emoji_food_beverage_outlined,
      ),
    ],
    interestingFacts: [
      'The number 8 is considered auspicious in Chinese culture because it sounds similar to prosperity.',
      'Traditional Chinese gardens are designed like three-dimensional ink paintings that unfold step by step.',
    ],
  ),
  CountryCulture(
    id: 'usa',
    name: 'USA',
    region: 'Americas',
    capital: 'Washington, D.C.',
    flag: '🇺🇸',
    tagline: 'Friendly openness, diversity, and direct courtesy',
    overview:
        'American culture blends regional identities and global communities. Warm casual greetings, punctuality, respect for personal space, and clear, friendly communication shape everyday interactions.',
    accentColor: Color(0xFF2E4057),
    greeting: 'Hello / Nice to meet you',
    greetingMeaning: 'A smile, steady eye contact, and a firm handshake are standard.',
    etiquette: [
      EtiquetteNote(
        title: 'Personal Space',
        description:
            'People typically appreciate about an arm’s length of personal space during casual conversation.',
        icon: Icons.social_distance_outlined,
      ),
      EtiquetteNote(
        title: 'Punctuality & Clarity',
        description:
            'Arriving on time for meetings and social plans is valued; polite directness is appreciated over ambiguity.',
        icon: Icons.schedule_outlined,
      ),
    ],
    traditions: [
      EtiquetteNote(
        title: 'Thanksgiving Gatherings',
        description:
            'A cherished autumn holiday centered on gratitude, family storytelling, and shared regional dishes.',
        icon: Icons.volunteer_activism_outlined,
      ),
    ],
    customs: [
      EtiquetteNote(
        title: 'Tipping Etiquette',
        description:
            'Leaving a 15–20% tip for attentive table service at sit-down restaurants is a widely practiced custom.',
        icon: Icons.receipt_long_outlined,
      ),
      EtiquetteNote(
        title: 'Small Talk',
        description:
            'Friendly light conversation with neighbors, baristas, or seatmates is a natural way to show warmth.',
        icon: Icons.chat_bubble_outline_rounded,
      ),
    ],
    heritage: [
      EtiquetteNote(
        title: 'Music & National Parks',
        description:
            'From jazz and blues to vast protected national parks, cultural heritage honors creativity and nature.',
        icon: Icons.landscape_outlined,
      ),
    ],
    dos: [
      'Hold doors open for people walking right behind you.',
      'Use "please," "thank you," and "excuse me" generously.',
      'Respect queues and arrive on time to appointments.',
    ],
    donts: [
      'Avoid skipping lines or crowding someone’s personal space.',
      'Do not forget to tip in full-service restaurants and rideshares.',
      'Avoid asking intrusive questions about income or age right away.',
    ],
    culturalExamples: [
      EtiquetteNote(
        title: 'Everyday Courtesy',
        description:
            'Holding a door open and offering a quick "Have a great day!" to cashiers reflects warm everyday friendliness.',
        icon: Icons.sentiment_satisfied_outlined,
      ),
    ],
    interestingFacts: [
      'Tipping evolved in the U.S. into a core part of hospitality culture across restaurants and personal services.',
      'Each region has distinct cultural rhythms—from Southern hospitality to brisk East Coast pacing.',
    ],
  ),
  CountryCulture(
    id: 'korea',
    name: 'South Korea',
    region: 'Asia',
    capital: 'Seoul',
    flag: '🇰🇷',
    tagline: 'Deep respect, warmth (jeong), and vibrant tradition',
    overview:
        'Korean culture balances dynamic innovation with deep respect for hierarchy, elders, and community warmth known as "jeong." Thoughtful gestures during greetings and shared meals express heartfelt care.',
    accentColor: Color(0xFF3A506B),
    greeting: 'Annyeonghaseyo (안녕하세요)',
    greetingMeaning: 'A polite hello accompanied by a slight bow of the head and shoulders.',
    etiquette: [
      EtiquetteNote(
        title: 'Two-Handed Gestures',
        description:
            'Give and receive objects, gifts, and drinks with both hands—especially when interacting with elders.',
        icon: Icons.handshake_outlined,
      ),
      EtiquetteNote(
        title: 'Respecting Age & Titles',
        description:
            'Using polite speech levels (jondaetmal) and acknowledging elders first reflects core cultural respect.',
        icon: Icons.record_voice_over_outlined,
      ),
    ],
    traditions: [
      EtiquetteNote(
        title: 'Chuseok Harvest Festival',
        description:
            'Families return home to honor ancestors, wear hanbok, and share traditional rice cakes (songpyeon).',
        icon: Icons.celebration_outlined,
      ),
    ],
    customs: [
      EtiquetteNote(
        title: 'Shoes Off Indoors',
        description:
            'Remove outdoor shoes before stepping onto elevated floors in homes and traditional restaurants.',
        icon: Icons.door_front_door_outlined,
      ),
      EtiquetteNote(
        title: 'Dining Harmony',
        description:
            'Wait for the eldest at the table to lift their spoon first, and keep rice bowls on the table rather than lifting them.',
        icon: Icons.dining_outlined,
      ),
    ],
    heritage: [
      EtiquetteNote(
        title: 'Hanok Villages & Palaces',
        description:
            'Courtyard wooden homes, royal palaces, and celadon pottery showcase serene harmony with seasonal landscapes.',
        icon: Icons.temple_buddhist_outlined,
      ),
    ],
    dos: [
      'Bow slightly when greeting someone older or meeting for the first time.',
      'Pour drinks for elders and peers using both hands.',
      'Say "Jal meokgesseumnida" before beginning a meal.',
    ],
    donts: [
      'Do not leave chopsticks sticking upright in a rice bowl.',
      'Avoid wearing shoes inside private homes or hanok stays.',
      'Do not pour your own drink before offering to refill others’.',
    ],
    culturalExamples: [
      EtiquetteNote(
        title: 'Pouring with Respect',
        description:
            'Hold the bottle with both hands when pouring for someone older, and turn slightly aside when drinking with elders.',
        icon: Icons.local_bar_outlined,
      ),
    ],
    interestingFacts: [
      'The Korean concept of "jeong" describes deep, enduring warmth and emotional connection among people.',
      'Hangul, the Korean alphabet created in the 15th century, is celebrated for its scientific clarity and elegance.',
    ],
  ),
];
