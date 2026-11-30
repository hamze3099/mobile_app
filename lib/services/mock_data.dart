import '../models/destination.dart';
import '../models/trip_plan.dart';
import '../models/chat_message.dart';
import '../models/user_profile.dart';

class MockData {
  static UserProfile defaultUser = UserProfile(
    id: '',
    name: 'Traveler',
    email: '',
    avatarUrl: '',
    travelStyle: 'Explorer',
    memberTier: 'New Explorer',
    tripsPlanned: 0,
    countriesVisited: 0,
    savedPlaces: 0,
  );

  static List<Destination> initialDestinations = [
    Destination(
      id: 'dest_1',
      name: 'Kyoto',
      country: 'Japan',
      category: 'Historical',
      imageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=800&q=80',
      rating: 4.9,
      reviewsCount: 1420,
      pricePerDay: 135.0,
      description: 'Kyoto, once the capital of Japan, is famous for its numerous classical Buddhist temples, gardens, imperial palaces, and traditional wooden houses.',
      highlights: ['Fushimi Inari-taisha', 'Arashiyama Bamboo Grove', 'Kinkaku-ji (Golden Pavilion)', 'Traditional Tea Ceremony'],
      bestSeason: 'Spring & Autumn',
      latitude: 35.0116,
      longitude: 135.7681,
      isFavorite: true,
    ),
    Destination(
      id: 'dest_2',
      name: 'Santorini',
      country: 'Greece',
      category: 'Beaches',
      imageUrl: 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?auto=format&fit=crop&w=800&q=80',
      rating: 4.8,
      reviewsCount: 1980,
      pricePerDay: 180.0,
      description: 'Santorini is one of the Cyclades islands in the Aegean Sea. Renowned for its dramatic views, stunning sunsets from Oia town, and blue-domed whitewashed churches.',
      highlights: ['Oia Sunset Viewpoint', 'Red Beach', 'Ancient Thera', 'Caldera Boat Tour'],
      bestSeason: 'May to October',
      latitude: 36.3932,
      longitude: 25.4615,
      isFavorite: true,
    ),
    Destination(
      id: 'dest_3',
      name: 'Banff National Park',
      country: 'Canada',
      category: 'Nature',
      imageUrl: 'https://images.unsplash.com/photo-1503614472-8c93d56e92ce?auto=format&fit=crop&w=800&q=80',
      rating: 4.95,
      reviewsCount: 1100,
      pricePerDay: 150.0,
      description: 'Banff is Canada’s oldest national park, nestled in the Rocky Mountains with turquoise glacial lakes, towering peaks, and wildlife viewing opportunities.',
      highlights: ['Lake Louise', 'Moraine Lake', 'Banff Gondola', 'Johnston Canyon Ice Walk'],
      bestSeason: 'June to September & Dec to March',
      latitude: 51.4968,
      longitude: -115.9281,
      isFavorite: false,
    ),
    Destination(
      id: 'dest_4',
      name: 'Paris',
      country: 'France',
      category: 'Urban',
      imageUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800&q=80',
      rating: 4.7,
      reviewsCount: 3200,
      pricePerDay: 210.0,
      description: 'Paris, France’s capital, is a major European city and a global center for art, fashion, gastronomy, and culture. Iconic for landmarks like the Eiffel Tower and Louvre.',
      highlights: ['Eiffel Tower', 'Louvre Museum', 'Montmartre & Sacré-Cœur', 'Seine River Cruise'],
      bestSeason: 'April to June & Sept to Nov',
      latitude: 48.8566,
      longitude: 2.3522,
      isFavorite: true,
    ),
    Destination(
      id: 'dest_5',
      name: 'Bali',
      country: 'Indonesia',
      category: 'Beaches',
      imageUrl: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=800&q=80',
      rating: 4.85,
      reviewsCount: 2600,
      pricePerDay: 75.0,
      description: 'Bali is an Indonesian island known for its forested volcanic mountains, iconic rice paddies, beaches, coral reefs, and peaceful yoga retreats.',
      highlights: ['Ubud Monkey Forest', 'Tegallalang Rice Terraces', 'Tanah Lot Temple', 'Seminyak Beach Club'],
      bestSeason: 'April to October',
      latitude: -8.4095,
      longitude: 115.1889,
      isFavorite: false,
    ),
    Destination(
      id: 'dest_6',
      name: 'Swiss Alps (Zermatt)',
      country: 'Switzerland',
      category: 'Adventure',
      imageUrl: 'https://images.unsplash.com/photo-1530122037265-a5f1f91d3b99?auto=format&fit=crop&w=800&q=80',
      rating: 4.9,
      reviewsCount: 890,
      pricePerDay: 260.0,
      description: 'Zermatt lies at the foot of the Matterhorn, offering world-class skiing, mountain hiking trails, crystal alpine lakes, and panoramic cogwheel train rides.',
      highlights: ['Matterhorn Glacier Paradise', 'Gornergrat Railway', 'Five Lakes Trail', 'Fondue Alpine Dining'],
      bestSeason: 'December to April & July to Sept',
      latitude: 45.9765,
      longitude: 7.7491,
      isFavorite: false,
    ),
    Destination(
      id: 'dest_7',
      name: 'Rome',
      country: 'Italy',
      category: 'Historical',
      imageUrl: 'https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&w=800&q=80',
      rating: 4.8,
      reviewsCount: 2950,
      pricePerDay: 160.0,
      description: 'Rome, the eternal city, features nearly 3,000 years of globally influential art, architecture, and culture on display across historic ruins and vibrant plazas.',
      highlights: ['Colosseum & Roman Forum', 'Vatican Museums & Sistine Chapel', 'Trevi Fountain', 'Trastevere Food Walk'],
      bestSeason: 'March to May & Sept to Nov',
      latitude: 41.9028,
      longitude: 12.4964,
      isFavorite: true,
    ),
    Destination(
      id: 'dest_8',
      name: 'Reykjavik & Golden Circle',
      country: 'Iceland',
      category: 'Nature',
      imageUrl: 'https://images.unsplash.com/photo-1509316975850-ff9c5deb0cd9?auto=format&fit=crop&w=800&q=80',
      rating: 4.88,
      reviewsCount: 1040,
      pricePerDay: 220.0,
      description: 'Iceland is home to geological wonders: glaciers, geysers, hot springs, waterfalls, black sand beaches, and magical Northern Lights dancing across winter skies.',
      highlights: ['Blue Lagoon Geothermal Spa', 'Gullfoss Waterfall', 'Thingvellir National Park', 'Aurora Borealis Safari'],
      bestSeason: 'Sept to March (Aurora) or June to Aug',
      latitude: 64.1466,
      longitude: -21.9426,
      isFavorite: false,
    ),
  ];

  static List<TripPlan> initialTrips = [
    TripPlan(
      id: 'trip_1',
      title: 'Spring Blossoms & Temples',
      destinationName: 'Kyoto',
      country: 'Japan',
      imageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=800&q=80',
      startDate: DateTime.now().add(const Duration(days: 14)),
      endDate: DateTime.now().add(const Duration(days: 20)),
      budget: 1800.0,
      budgetTier: 'Moderate',
      interests: ['Culture', 'Photography', 'Food & Dining'],
      travelerType: 'Solo',
      travelersCount: 1,
      status: 'Upcoming',
      days: [
        ItineraryDay(
          dayNumber: 1,
          title: 'Arrival & Gion Lanterns Walk',
          activities: [
            ItineraryActivity(
              time: '10:00 AM',
              title: 'Check into Traditional Ryokan',
              location: 'Gion District',
              notes: 'Drop luggage, receive welcome matcha and wagashi sweet.',
              estimatedCost: 0.0,
            ),
            ItineraryActivity(
              time: '02:00 PM',
              title: 'Kiyomizu-dera Temple Exploration',
              location: 'Higashiyama Ward',
              notes: 'Spectacular wooden veranda overlooking spring trees.',
              estimatedCost: 15.0,
            ),
            ItineraryActivity(
              time: '06:30 PM',
              title: 'Evening Kaiseki Dinner & Night Walk',
              location: 'Shirakawa Canal',
              notes: 'Multi-course seasonal Japanese banquet.',
              estimatedCost: 65.0,
            ),
          ],
        ),
        ItineraryDay(
          dayNumber: 2,
          title: 'Bamboo Groves & Golden Pavilions',
          activities: [
            ItineraryActivity(
              time: '08:00 AM',
              title: 'Early Morning Bamboo Forest',
              location: 'Arashiyama',
              notes: 'Beat crowds to experience the peaceful morning breeze.',
              estimatedCost: 0.0,
            ),
            ItineraryActivity(
              time: '01:00 PM',
              title: 'Kinkaku-ji (Golden Pavilion)',
              location: 'Kita Ward',
              notes: 'Zen temple whose top two floors are covered in gold leaf.',
              estimatedCost: 12.0,
            ),
            ItineraryActivity(
              time: '05:00 PM',
              title: 'Matcha Tasting Workshop',
              location: 'Uji Route',
              notes: 'Learn whisking techniques with a master.',
              estimatedCost: 35.0,
            ),
          ],
        ),
      ],
    ),
    TripPlan(
      id: 'trip_2',
      title: 'Romantic Aegean Escape',
      destinationName: 'Santorini',
      country: 'Greece',
      imageUrl: 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?auto=format&fit=crop&w=800&q=80',
      startDate: DateTime.now().add(const Duration(days: 45)),
      endDate: DateTime.now().add(const Duration(days: 50)),
      budget: 2400.0,
      budgetTier: 'Luxury',
      interests: ['Relaxation', 'Beaches', 'Photography'],
      travelerType: 'Couple',
      travelersCount: 2,
      status: 'Upcoming',
      days: [
        ItineraryDay(
          dayNumber: 1,
          title: 'Cliffside Panorama & Welcome Wine',
          activities: [
            ItineraryActivity(
              time: '01:00 PM',
              title: 'Check-in to Caldera Cave Suite',
              location: 'Oia Cliffs',
              notes: 'Private infinity plunge pool overlooking volcano.',
              estimatedCost: 0.0,
            ),
            ItineraryActivity(
              time: '06:00 PM',
              title: 'Sunset Catamaran Cruise',
              location: 'Amoudi Bay',
              notes: 'Includes Greek BBQ dinner and swimming in warm springs.',
              estimatedCost: 140.0,
            ),
          ],
        ),
      ],
    ),
  ];

  static List<String> commonQuestions = [
    '🎒 What should I pack for a 5-day European trip?',
    '💰 How do I plan a budget-friendly vacation?',
    '✈️ Tips for finding cheap flights and hotels?',
    '🏖️ What are the top recommended beaches in 2026?',
    '🛂 What passport and travel insurance rules should I check?',
    '🍽️ How can I discover authentic local food safely?',
  ];

  static List<ChatMessage> initialChatMessages = [
    ChatMessage(
      id: 'bot_welcome',
      text: 'Hello! 👋 I am your Wayfinder AI Travel Guide.\n\nI can help you build custom itineraries, suggest hidden travel gems, recommend packing lists, or estimate trip budgets.\n\nTap any quick prompt below or type your question!',
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      quickReplies: [
        '🎒 Packing advice',
        '💰 Budget planning',
        '✈️ Best flight tips',
        '🏖️ Beach destinations',
      ],
    ),
  ];

  static String getBotResponse(String userQuery) {
    final query = userQuery.toLowerCase().trim();

    if (query.contains('pack') || query.contains('bag') || query.contains('luggage')) {
      return '🎒 **Packing Essentials for Smart Travel:**\n\n'
          '• **Clothing:** 4-5 breathable tops, 2 pairs of versatile bottoms, 1 light jacket/rain shell, comfortable walking sneakers.\n'
          '• **Documents:** Passport, e-tickets, international driver’s license, health insurance copy stored digitally.\n'
          '• **Tech:** Universal travel power adapter, high-capacity power bank (10,000mAh+), compact charging cables.\n'
          '• **Health & Comfort:** Compression socks for flights, reusable filtered water bottle, personal first-aid pouch with band-aids and motion sickness tablets.\n'
          '💡 *Pro-tip: Roll your clothes instead of folding to save 30% suitcase space!*';
    }

    if (query.contains('budget') || query.contains('cheap') || query.contains('cost') || query.contains('save money')) {
      return '💰 **Smart Budget Travel Strategies:**\n\n'
          '1. **Rule of 50/30/20:** Allocate 50% for flights & lodging, 30% for food & experiences, and 20% for emergency cushion.\n'
          '2. **Travel in Shoulder Season:** Visiting in May/September yields 40% cheaper lodging and half the crowds.\n'
          '3. **Eat Like a Local:** Skip restaurants near major monuments; wander 3-4 blocks away for authentic family bistros.\n'
          '4. **Public Transit Passes:** Always buy multi-day subway/train tourist passes instead of single rides or cabs.\n'
          '5. **Free Museum Days:** Many European & Asian museums offer free entry on the first Sunday of each month!';
    }

    if (query.contains('flight') || query.contains('air') || query.contains('hotel') || query.contains('book')) {
      return '✈️ **Hacking Flights & Accommodations:**\n\n'
          '• **Booking Window:** Best window is 6 to 8 weeks before departure for international flights.\n'
          '• **Incognito & Flexible Dates:** Search using private browsing and use flexible +-3 day view to spot fare drops.\n'
          '• **Mid-Week Flights:** Tuesdays and Wednesdays generally offer lower airfare than Fridays and Sundays.\n'
          '• **Neighborhood Safety:** Book hotels adjacent to metro lines rather than directly in downtown centers to cut prices in half.';
    }

    if (query.contains('beach') || query.contains('island') || query.contains('summer')) {
      return '🏖️ **Top Recommended Beach Getaways in 2026:**\n\n'
          '• **Santorini & Milos, Greece:** Dramatic cliffside panoramas, volcanic black & red beaches, crystal Aegean waters.\n'
          '• **Bali & Nusa Penida, Indonesia:** Tropical luxury, world-famous surf spots, emerald diving coves.\n'
          '• **Amalfi Coast, Italy:** Pastel cliff towns, secluded pebble bays, fresh seafood & lemon groves.\n'
          '• **Cancún & Tulum, Mexico:** Soft white sand, ancient Mayan ruins overlooking the turquoise Caribbean sea.\n\n'
          'Want me to help you generate a full beach itinerary?';
    }

    if (query.contains('visa') || query.contains('passport') || query.contains('insurance')) {
      return '🛂 **Passport & Travel Insurance Rules:**\n\n'
          '• **6-Month Validity Rule:** Most international borders require your passport to remain valid at least 6 months beyond your travel return date.\n'
          '• **Blank Pages:** Ensure you have at least 2 to 4 consecutive blank stamp pages.\n'
          '• **Electronic Authorizations:** Check for requirements like ESTA (USA), ETIAS (Europe), or e-visas well in advance.\n'
          '• **Travel Insurance:** Ensure your policy includes emergency medical repatriation and trip delay/cancellation coverage.';
    }

    if (query.contains('food') || query.contains('restaurant') || query.contains('eat') || query.contains('dish')) {
      return '🍽️ **Discovering Authentic Food Safely:**\n\n'
          '• **Follow the Queues:** If a street vendor or trattoria has a line of local grandmothers and workers, it is fresh and delicious!\n'
          '• **Look for Short Menus:** A 1-page menu usually means the kitchen prepares fresh seasonal ingredients each morning.\n'
          '• **Dietary Translation Cards:** Save a digital note in the local language listing any severe food allergies.\n'
          '• **Local Food Markets:** Visit early morning central farmers markets for the freshest pastries, fruits, and cheeses.';
    }

    if (query.contains('kyoto') || query.contains('japan')) {
      return '🇯🇵 **Kyoto Quick Highlights:**\n\n'
          '• **Must See:** Fushimi Inari Shrine (go at 6:30 AM for tranquility), Arashiyama Bamboo Grove, Kinkaku-ji.\n'
          '• **Eats:** Fresh matcha parfaits, Yudofu (tofu hot pot), Nishiki Market skewers.\n'
          '• **Transit:** Get an IC card (Suica/Pasmo/ICOCA) for frictionless bus and subway travel!';
    }

    if (query.contains('paris') || query.contains('france')) {
      return '🇫🇷 **Paris Insider Tips:**\n\n'
          '• **Iconic Sights:** Book Louvre & Eiffel Tower tickets at least 3 weeks ahead.\n'
          '• **Hidden Gem:** Stroll through Canal Saint-Martin or the gardens of Musée Rodin.\n'
          '• **Etiquette:** Always say "Bonjour, Madame/Monsieur" when stepping into any shop or café!';
    }

    // Default response
    return '🗺️ **Wayfinder Travel Assistant:**\n\n'
        'Great question about "$userQuery"!\n\n'
        'For optimal planning, I recommend defining your:\n'
        '1. Target travel duration & dates\n'
        '2. Preferred comfort tier (Budget vs Luxury)\n'
        '3. Focus: Historical exploration, relaxing beaches, mountain adventures, or culinary tours.\n\n'
        'You can also head over to the **Trip Planner** tab to generate a complete custom day-by-day itinerary!';
  }
}

