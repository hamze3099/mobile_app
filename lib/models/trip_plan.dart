class ItineraryActivity {
  final String time; // e.g. "09:00 AM"
  final String title;
  final String location;
  final String notes;
  final double estimatedCost;

  ItineraryActivity({
    required this.time,
    required this.title,
    required this.location,
    required this.notes,
    required this.estimatedCost,
  });
}

class ItineraryDay {
  final int dayNumber;
  final String title;
  final List<ItineraryActivity> activities;

  ItineraryDay({
    required this.dayNumber,
    required this.title,
    required this.activities,
  });
}

class TripPlan {
  final String id;
  final String title;
  final String destinationName;
  final String country;
  final String imageUrl;
  final DateTime startDate;
  final DateTime endDate;
  final double budget;
  final String budgetTier; // Budget, Moderate, Luxury
  final List<String> interests;
  final String travelerType; // Solo, Couple, Family, Friends
  final int travelersCount;
  final List<ItineraryDay> days;
  final String status; // Upcoming, Active, Completed

  TripPlan({
    required this.id,
    required this.title,
    required this.destinationName,
    required this.country,
    required this.imageUrl,
    required this.startDate,
    required this.endDate,
    required this.budget,
    required this.budgetTier,
    required this.interests,
    required this.travelerType,
    required this.travelersCount,
    required this.days,
    this.status = 'Upcoming',
  });

  int get durationInDays {
    return endDate.difference(startDate).inDays + 1;
  }
}
