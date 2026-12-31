import '../models/festival.dart';

/// Structured database of major Tamil festivals, history, foods, rituals, and guides.
abstract final class FestivalRepository {
  static const List<String> categories = [
    'All',
    'Harvest',
    'New Year',
    'Lights',
    'Devotional',
    'Cultural',
  ];

  /// Returns festivals sorted by soonest upcoming occurrence from [reference].
  static List<Festival> upcomingFrom(DateTime reference) {
    final sorted = List<Festival>.from(festivals);
    sorted.sort((a, b) => a.daysUntil(reference).compareTo(b.daysUntil(reference)));
    return sorted;
  }

  /// Finds a festival by its unique [id], or returns null if not found.
  static Festival? byId(String id) {
    for (final festival in festivals) {
      if (festival.id == id) return festival;
    }
    return null;
  }

  /// Returns all festivals matching [category].
  static List<Festival> byCategory(FestivalCategory category) {
    return festivals.where((f) => f.categoryType == category).toList();
  }

  static const List<Festival> festivals = [
    Festival(
      id: 'pongal',
      name: 'Thai Pongal',
      tamilName: 'தைப் பொங்கல்',
      dateLabel: 'Jan 14 – Jan 17',
      tamilMonth: 'Thai (தை)',
      category: 'Harvest',
      month: 1,
      day: 14,
      durationDays: 4,
      shortDescription:
          'Four-day Tamil harvest festival thanking the Sun, nature, and cattle for abundance.',
      history:
          'Rooted in Sangam-era agrarian traditions, Thai Pongal evolved from ancient Thai Neeradal and harvest thanksgiving rites celebrated across the Tamil country over 2,000 years ago.',
      significance:
          'Thai Pongal marks the start of the auspicious Tamil month of Thai and celebrates the winter harvest. Families boil freshly harvested rice with milk and jaggery until it overflows, symbolizing prosperity and gratitude.',
      traditionalFoods: [
        'Sakkarai Pongal (sweet jaggery rice)',
        'Ven Pongal (savory pepper-ghee rice)',
        'Kootu with seven seasonal vegetables',
        'Fresh sugarcane & banana',
      ],
      rituals: [
        'Bhogi bonfires to clear old clutter and welcome renewal',
        'Surya Pongal offering to the rising Sun at dawn',
        'Mattu Pongal bathing and decorating farm cattle',
        'Kaanum Pongal family visits and elders’ blessings',
      ],
      traditions: [
        'Drawing intricate rice-flour kolam at the threshold at dawn',
        'Cooking sweet Pongal in a decorated clay pot outdoors',
        'Honoring cattle during Mattu Pongal with turmeric and garlands',
        'Visiting relatives and elders during Kaanum Pongal',
      ],
      guideSteps: [
        'Clean and decorate the home entrance with sugarcane and mango leaves.',
        'Prepare the clay pot with turmeric plant tied around its neck.',
        'Boil fresh milk and new rice at the auspicious morning hour.',
        'Chant "Pongalo Pongal!" as the pot overflows and offer to Surya.',
      ],
      checklist: [
        ChecklistTask(id: 'pongal_1', title: 'Buy fresh sugarcane stalks and turmeric'),
        ChecklistTask(id: 'pongal_2', title: 'Draw festive kolam with kaavi border'),
        ChecklistTask(id: 'pongal_3', title: 'Prepare raw rice, jaggery, and ghee'),
        ChecklistTask(id: 'pongal_4', title: 'Set up clay pot and mango leaf toran'),
      ],
    ),
    Festival(
      id: 'thaipusam',
      name: 'Thaipusam',
      tamilName: 'தைப்பூசம்',
      dateLabel: 'Jan / Feb',
      tamilMonth: 'Thai (தை)',
      category: 'Devotional',
      month: 2,
      day: 1,
      durationDays: 1,
      shortDescription:
          'Devotional festival dedicated to Lord Murugan celebrating faith, discipline, and grace.',
      history:
          'Commemorates the day Goddess Parvati bestowed the sacred Vel (lance) upon Lord Murugan to overcome darkness and restore cosmic balance.',
      significance:
          'Observed on the full moon of Thai when the Poosam star aligns, devotees wear yellow or saffron attire, carry kavadi or paal kudam, and sing Murugan hymns.',
      traditionalFoods: [
        'Palani Panchamirtham (five-nectar fruit preserve)',
        'Millet & jaggery Payasam',
        'Sattvic temple Annadhanam meals',
      ],
      rituals: [
        'Carrying Paal Kudam (sacred milk pots) in procession',
        'Kavadi Aattam devotional dance and vow fulfillment',
        'Abhishekam with milk, sandalwood, and vibhuti',
      ],
      traditions: [
        'Carrying Paal Kudam (milk pots) or decorated Kavadi in procession',
        'Observing fasts and chanting Skanda Sashti Kavacham',
        'Offering Panchamirtham and vibhuti at Murugan temples',
      ],
      guideSteps: [
        'Observe a simple sattvic meal or fast prior to the festival.',
        'Prepare fresh flowers and milk offerings early in the morning.',
        'Visit a nearby Murugan temple for abhishekam and prayers.',
      ],
      checklist: [
        ChecklistTask(id: 'thaipusam_1', title: 'Prepare yellow or saffron traditional attire'),
        ChecklistTask(id: 'thaipusam_2', title: 'Arrange flowers, fruits, and panchamirtham'),
        ChecklistTask(id: 'thaipusam_3', title: 'Plan early morning temple visit'),
      ],
    ),
    Festival(
      id: 'panguni_uthiram',
      name: 'Panguni Uthiram',
      tamilName: 'பங்குனி உத்திரம்',
      dateLabel: 'Mar / Apr',
      tamilMonth: 'Panguni (பங்குனி)',
      category: 'Devotional',
      month: 3,
      day: 25,
      durationDays: 1,
      shortDescription:
          'Auspicious full-moon festival celebrating divine marriages and temple processions.',
      history:
          'Celebrated since classical temple eras in Palani, Madurai, and Mylapore, Panguni Uthiram marks sacred celestial unions on the final full moon of the Tamil year.',
      significance:
          'Celebrated when the Uthiram star coincides with the full moon in Panguni, this day commemorates the celestial weddings of Murugan-Deivanai and Shiva-Parvati.',
      traditionalFoods: [
        'Thengai Sadam (coconut rice)',
        'Paal Payasam (milk-vermicelli pudding)',
        'Ellu Urundai (sesame-jaggery ladoo)',
      ],
      rituals: [
        'Attending temple Thirukalyanam (sacred wedding) ceremonies',
        'Lighting ghee lamps for harmony in family life',
        'Chanting Thevaram and Thiruppugazh hymns',
      ],
      traditions: [
        'Attending Thirukalyanam (sacred wedding) rituals at temples',
        'Offering floral garlands and sweet pongal prasadam',
        'Participating in evening temple chariot processions',
      ],
      guideSteps: [
        'Clean the home shrine and light two brass lamps at dawn.',
        'Prepare sweet offerings and fresh jasmine garlands.',
        'Visit a local Murugan or Shiva temple for Thirukalyanam darshan.',
      ],
      checklist: [
        ChecklistTask(id: 'panguni_1', title: 'Order fresh jasmine and rose garlands'),
        ChecklistTask(id: 'panguni_2', title: 'Prepare sweet pongal or payasam offering'),
        ChecklistTask(id: 'panguni_3', title: 'Check local temple Thirukalyanam timings'),
      ],
    ),
    Festival(
      id: 'puthandu',
      name: 'Tamil Puthandu',
      tamilName: 'தமிழ் புத்தாண்டு',
      dateLabel: 'Apr 14',
      tamilMonth: 'Chithirai (சித்திரை)',
      category: 'New Year',
      month: 4,
      day: 14,
      durationDays: 1,
      shortDescription:
          'Traditional Tamil New Year welcoming renewal, harmony, and auspicious beginnings.',
      history:
          'Aligned with the Sun’s entry into Mesha (Aries) in the sidereal Tamil solar calendar, Puthandu has been observed for centuries as the start of the 60-year cyclic almanac.',
      significance:
          'Celebrated on the first day of Chithirai, Puthandu marks the solar New Year in the Tamil calendar. Families begin the day by viewing an auspicious tray (Kani) of fruits, flowers, mirror, and gold.',
      traditionalFoods: [
        'Maanga Pachadi (sweet-sour-bitter raw mango relish)',
        'Veppam Poo Rasam (neem blossom rasam)',
        'Paruppu Payasam & Medu Vadai',
      ],
      rituals: [
        'Kani Kaanal — viewing the auspicious morning tray at sunrise',
        'Panchangam reading for the new year’s almanac',
        'Seeking blessings and Kai Vishesham from elders',
      ],
      traditions: [
        'Arranging the morning Kani tray with mango, banana, betel leaves, and mirror',
        'Preparing Maanga Pachadi blending sweet, sour, bitter, and spicy flavors',
        'Reading the new Panchangam (almanac) and seeking elders’ blessings',
        'Wearing new traditional attire and visiting local temples',
      ],
      guideSteps: [
        'Arrange the Kani tray the night before so it is the first sight at dawn.',
        'Take an oil bath early in the morning and wear fresh clothes.',
        'Cook Maanga Pachadi symbolizing life’s balanced emotions.',
        'Greet family with "Puthandu Vazthukkal" and share festive sweets.',
      ],
      checklist: [
        ChecklistTask(id: 'puthandu_1', title: 'Gather raw mango, neem flowers, and jaggery'),
        ChecklistTask(id: 'puthandu_2', title: 'Prepare the auspicious Kani tray'),
        ChecklistTask(id: 'puthandu_3', title: 'Clean the puja altar and light brass lamps'),
      ],
    ),
    Festival(
      id: 'chithirai_thiruvizha',
      name: 'Chithirai Thiruvizha',
      tamilName: 'சித்திரை திருவிழா',
      dateLabel: 'Apr / May',
      tamilMonth: 'Chithirai (சித்திரை)',
      category: 'Cultural',
      month: 4,
      day: 24,
      durationDays: 12,
      region: 'Madurai & Tamil Nadu',
      shortDescription:
          'Grand cultural festival in Madurai celebrating Meenakshi Thirukalyanam and Kallazhagar.',
      history:
          'Unified during the Nayak period in the 17th century under Thirumalai Nayakkar, Chithirai Thiruvizha merged two ancient Madurai festivals into a 12-day civic and cultural celebration.',
      significance:
          'One of Tamil Nadu’s largest heritage festivals, Chithirai Thiruvizha unites Shaivite and Vaishnavite traditions through music, folk arts, and majestic temple processions.',
      traditionalFoods: [
        'Panagam (cool jaggery-cardamom drink)',
        'Neer Mor (spiced buttermilk)',
        'Madurai Jigarthanda & festive sweets',
      ],
      rituals: [
        'Meenakshi Pattabhishekam & Thirukalyanam ceremonies',
        'Therottam temple chariot procession',
        'Kallazhagar’s ceremonial entry into the Vaigai river',
      ],
      traditions: [
        'Celebrating Meenakshi-Sundareshwarar wedding ceremonies',
        'Pulling decorated temple cars (Therottam) through heritage streets',
        'Welcoming Lord Kallazhagar entering the Vaigai river',
        'Serving buttermilk and panagam to pilgrims under the summer sun',
      ],
      guideSteps: [
        'Read the story of Meenakshi Thirukalyanam with family.',
        'Prepare cool panagam (jaggery-cardamom drink) to share.',
        'Join cultural music or temple festival broadcasts.',
      ],
      checklist: [
        ChecklistTask(id: 'chithirai_1', title: 'Stock jaggery, dry ginger, and cardamom for panagam'),
        ChecklistTask(id: 'chithirai_2', title: 'Plan family cultural storytelling evening'),
        ChecklistTask(id: 'chithirai_3', title: 'Prepare light cotton festive attire'),
      ],
    ),
    Festival(
      id: 'aadi_perukku',
      name: 'Aadi Perukku',
      tamilName: 'ஆடிப் பெருக்கு',
      dateLabel: 'Aug 2 – Aug 3',
      tamilMonth: 'Aadi (ஆடி)',
      category: 'Harvest',
      month: 8,
      day: 3,
      durationDays: 1,
      region: 'Cauvery Delta & Tamil Nadu',
      shortDescription:
          'Monsoon river-worship festival honoring water abundance, fertility, and sowing.',
      history:
          'Celebrated along the Cauvery riverbanks since Chola times, Aadi Perukku marks the arrival of southwest monsoon swells that nourish Tamil agriculture.',
      significance:
          'Observed on the 18th day of Aadi when monsoon waters swell the Cauvery and other rivers, communities gather along riverbanks to thank nature for sustaining crops.',
      traditionalFoods: [
        'Chitrannam (lemon, tamarind, coconut & curd rice)',
        'Kappu Arisi (sweetened rice with coconut)',
        'Appalam & spiced sundal',
      ],
      rituals: [
        'Floating flower-lamp offerings on banana leaves',
        'Tying auspicious yellow Manjal Kayiru threads',
        'Symbolic seed sowing (Mulaippari) for harvest fertility',
      ],
      traditions: [
        'Offering turmeric, flowers, and lamps on banana leaves by riverbanks',
        'Preparing Chitrannam (lemon, tamarind, coconut, and curd rice varieties)',
        'Tying auspicious yellow turmeric threads (Manjal Kayiru)',
        'Sowing symbolic seeds (Mulaippari) for a bountiful season',
      ],
      guideSteps: [
        'Cook colorful variety rice dishes for a family riverbank or home picnic.',
        'Arrange betel leaves, turmeric, and floating flower lamps.',
        'Express gratitude for water and nature’s cycles.',
      ],
      checklist: [
        ChecklistTask(id: 'aadi_1', title: 'Prepare ingredients for lemon, tamarind, and coconut rice'),
        ChecklistTask(id: 'aadi_2', title: 'Gather banana leaves, flowers, and turmeric'),
        ChecklistTask(id: 'aadi_3', title: 'Pack picnic basket for family gathering'),
      ],
    ),
    Festival(
      id: 'vinayagar_chaturthi',
      name: 'Vinayagar Chaturthi',
      tamilName: 'விநாயகர் சதுர்த்தி',
      dateLabel: 'Aug / Sep',
      tamilMonth: 'Aavani (ஆவணி)',
      category: 'Devotional',
      month: 9,
      day: 7,
      durationDays: 1,
      shortDescription:
          'Joyful celebration honoring Lord Pillaiyar (Ganesha) with eco-friendly clay idols and kozhukattai.',
      history:
          'In Tamil homes, Pillaiyar worship begins with simple turmeric-cone icons (Manjal Pillaiyar) before welcoming handcrafted clay idols during Aavani.',
      significance:
          'Devotees welcome eco-friendly clay Pillaiyar idols into their homes, seeking wisdom and obstacle-free beginnings before immersing the clay in water.',
      traditionalFoods: [
        'Pooranam Kozhukattai (sweet coconut-jaggery dumplings)',
        'Kara Kozhukattai (savory lentil-steamed dumplings)',
        'Sundal & Ellu Kozhukattai',
      ],
      rituals: [
        'Installing an eco-friendly clay Pillaiyar on a banana leaf',
        'Offering 21 Arugampul grass blades and Erukku garlands',
        'Eco-conscious clay visarjan after evening aarti',
      ],
      traditions: [
        'Crafting or buying unpainted eco-friendly clay Pillaiyar idols',
        'Steaming sweet and savory Modakam / Kozhukattai',
        'Offering Arugampul (bermuda grass) and erukku flower garlands',
      ],
      guideSteps: [
        'Choose a natural, unpainted clay idol for eco-friendly worship.',
        'Decorate the altar with a small festive umbrella and grass garlands.',
        'Steam coconut-jaggery kozhukattai for morning neivedhyam.',
      ],
      checklist: [
        ChecklistTask(id: 'vinayagar_1', title: 'Source an eco-friendly clay Pillaiyar idol'),
        ChecklistTask(id: 'vinayagar_2', title: 'Buy rice flour, grated coconut, and jaggery'),
        ChecklistTask(id: 'vinayagar_3', title: 'Gather Arugampul grass and flowers'),
      ],
    ),
    Festival(
      id: 'navaratri',
      name: 'Navaratri & Golu',
      tamilName: 'நவராத்திரி கொலு',
      dateLabel: 'Sep / Oct',
      tamilMonth: 'Purattasi (புரட்டாசி)',
      category: 'Cultural',
      month: 10,
      day: 11,
      durationDays: 9,
      shortDescription:
          'Nine nights of music, storytelling, and stepped Golu doll displays honoring Sakti.',
      history:
          'The Tamil Bommai Golu tradition preserves artisan clay-doll craft from towns like Cuddalore and Madurai, turning homes into community stages for music and storytelling.',
      significance:
          'Tamil households set up odd-numbered Golu steps displaying handcrafted dolls representing deities, daily life, and epics, inviting neighbors for sundal and songs.',
      traditionalFoods: [
        'Nine varieties of Sundal (chickpea, peanut, green gram)',
        'Sakkarai Pongal & Kalkandu Sadam',
        'Vetrilai Paaku Thamboolam fruit bags',
      ],
      rituals: [
        'Arranging odd-numbered Golu steps with Kalasam on top',
        'Evening musical gatherings and Lalitha Sahasranamam',
        'Saraswati Puja & Vidyarambham on Vijayadashami',
      ],
      traditions: [
        'Setting up 5, 7, or 9 stepped Golu displays with clay dolls',
        'Cooking a different protein-rich sundal each evening',
        'Inviting guests to sing classical kritis and exchange thamboolam',
        'Celebrating Saraswati Puja and Vijayadashami on the final days',
      ],
      guideSteps: [
        'Assemble sturdy Golu steps and drape them with clean cloth.',
        'Arrange dolls from nature and daily life at the base to deities at the top.',
        'Prepare daily sundal and welcome friends for evening music.',
        'Place books and instruments for Saraswati Puja on the ninth day.',
      ],
      checklist: [
        ChecklistTask(id: 'navaratri_1', title: 'Set up odd-numbered Golu steps and cloth'),
        ChecklistTask(id: 'navaratri_2', title: 'Stock chickpeas, peanuts, and green gram for sundal'),
        ChecklistTask(id: 'navaratri_3', title: 'Prepare thamboolam bags for guests'),
      ],
    ),
    Festival(
      id: 'deepavali',
      name: 'Deepavali',
      tamilName: 'தீபாவளி',
      dateLabel: 'Oct / Nov (Aippasi)',
      tamilMonth: 'Aippasi (ஐப்பசி)',
      category: 'Lights',
      month: 10,
      day: 29,
      durationDays: 1,
      shortDescription:
          'Festival of lights celebrating the triumph of wisdom and light over darkness.',
      history:
          'In Tamil tradition, Deepavali commemorates the defeat of Narakasura and is uniquely observed at pre-dawn on Naraka Chaturdashi with herbal oil baths.',
      significance:
          'In Tamil Nadu, Deepavali begins before sunrise with an auspicious sesame-oil bath (Ganga Snanam), wearing new clothes, sharing homemade sweets, and lighting rows of oil lamps.',
      traditionalFoods: [
        'Adhirasam (fermented rice-jaggery pastry)',
        'Kai Murukku & Ribbon Pakoda',
        'Deepavali Lehiyam (herbal digestive confection)',
      ],
      rituals: [
        'Ennai Theichu Kulithal (pre-dawn sesame oil bath)',
        'Applying turmeric/kumkum to new clothes before wearing',
        'Lighting clay agal vilakku lamps at dusk',
      ],
      traditions: [
        'Pre-dawn herbal sesame oil bath (Ennai Theichu Kulithal)',
        'Sharing Deepavali Lehiyam for digestion after rich sweets',
        'Preparing murukku, adhirasam, and laddu with family',
        'Lighting clay agal vilakku lamps across balconies and courtyards',
      ],
      guideSteps: [
        'Warm sesame oil with pepper and cumin the evening before.',
        'Take the traditional pre-dawn oil bath and wear new attire.',
        'Seek blessings from elders and exchange sweet boxes with neighbors.',
        'Light clay lamps at dusk to welcome warmth and peace.',
      ],
      checklist: [
        ChecklistTask(id: 'deepavali_1', title: 'Stock sesame oil and shikakai powder'),
        ChecklistTask(id: 'deepavali_2', title: 'Prepare murukku and adhirasam batter'),
        ChecklistTask(id: 'deepavali_3', title: 'Soak clay lamps and arrange cotton wicks'),
      ],
    ),
    Festival(
      id: 'karthigai',
      name: 'Karthigai Deepam',
      tamilName: 'கார்த்திகை தீபம்',
      dateLabel: 'Nov / Dec',
      tamilMonth: 'Karthigai (கார்த்திகை)',
      category: 'Lights',
      month: 12,
      day: 4,
      durationDays: 1,
      shortDescription:
          'Ancient Tamil festival of lamps honoring Murugan and Shiva with glowing agal lights.',
      history:
          'Mentioned in Sangam literature such as Ahananuru and Karthigai poems, Karthigai Deepam is one of the oldest recorded Tamil festivals of light.',
      significance:
          'Celebrated on the full moon day of Karthigai, homes and temples glow with hundreds of clay oil lamps, commemorating the pillar of light at Tiruvannamalai.',
      traditionalFoods: [
        'Pori Urundai (puffed rice & jaggery balls)',
        'Aval Pori (flattened rice sweets)',
        'Appam (sweet rice-banana fritters)',
      ],
      rituals: [
        'Lighting clay agal vilakku rows from threshold to courtyard',
        'Observing the evening Maha Deepam beacon',
        'Offering Appam and Pori Urundai during twilight prayers',
      ],
      traditions: [
        'Lighting rows of clay agal lamps around the home',
        'Preparing Pori Urundai (puffed rice and jaggery balls)',
        'Chanting Thiruppugazh and lighting the evening Maha Deepam lamp',
      ],
      guideSteps: [
        'Soak new clay lamps in water for a few hours and dry them.',
        'Fill lamps with gingelly oil or ghee and place cotton wicks.',
        'Offer Pori Urundai during evening prayers.',
        'Light lamps from the doorway inward at sunset.',
      ],
      checklist: [
        ChecklistTask(id: 'karthigai_1', title: 'Buy clay agal lamps and cotton wicks'),
        ChecklistTask(id: 'karthigai_2', title: 'Make puffed rice jaggery balls (Pori Urundai)'),
        ChecklistTask(id: 'karthigai_3', title: 'Arrange lamps safely along steps and windows'),
      ],
    ),
  ];
}
