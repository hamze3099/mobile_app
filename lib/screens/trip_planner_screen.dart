import 'package:flutter/material.dart';
import '../models/trip_plan.dart';
import '../services/app_state.dart';
import '../widgets/trip_card.dart';

class TripPlannerScreen extends StatefulWidget {
  final AppState appState;

  const TripPlannerScreen({super.key, required this.appState});

  @override
  State<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends State<TripPlannerScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Form Fields
  String _selectedDestination = 'Kyoto';
  String _customDestination = '';
  DateTime _startDate = DateTime.now().add(const Duration(days: 7));
  DateTime _endDate = DateTime.now().add(const Duration(days: 12));
  String _budgetTier = 'Moderate';
  double _customBudget = 1500;
  String _travelerType = 'Solo';
  int _travelersCount = 1;

  final List<String> _availableInterests = [
    'Culture & Temples',
    'Food & Gastronomy',
    'Nature & Parks',
    'Adventure & Hiking',
    'Beaches & Relaxation',
    'Photography',
    'Shopping & Souvenirs',
    'Nightlife & Cafes',
  ];

  final Set<String> _selectedInterests = {'Culture & Temples', 'Food & Gastronomy'};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _selectDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 730)),
      initialDateRange: DateTimeRange(start: _startDate, end: _endDate),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }

  void _generateTripPlan() {
    final destinationName = _customDestination.trim().isNotEmpty
        ? _customDestination.trim()
        : _selectedDestination;

    // Find destination image if available
    final matchedDest = widget.appState.destinations.firstWhere(
      (d) => d.name.toLowerCase() == destinationName.toLowerCase(),
      orElse: () => widget.appState.destinations.first,
    );

    final durationDays = _endDate.difference(_startDate).inDays + 1;

    // Build intelligent itinerary days
    final List<ItineraryDay> generatedDays = [];
    for (int day = 1; day <= durationDays && day <= 5; day++) {
      generatedDays.add(
        ItineraryDay(
          dayNumber: day,
          title: day == 1
              ? 'Arrival & Neighborhood Discovery'
              : day == 2
                  ? 'Key Landmarks & Cultural Sights'
                  : day == 3
                      ? 'Local Culinary Walk & Hidden Spots'
                      : day == 4
                          ? 'Nature & Scenic Viewpoints'
                          : 'Farewell Leisure & Local Souvenirs',
          activities: [
            ItineraryActivity(
              time: '09:00 AM',
              title: day == 1
                  ? 'Check-in & Morning Refreshment'
                  : 'Breakfast at Traditional Artisan Café',
              location: '$destinationName Center',
              notes: 'Fuel up for the day with regional specialties.',
              estimatedCost: 15.0,
            ),
            ItineraryActivity(
              time: '11:30 AM',
              title: day == 1
                  ? 'Orientation Walk & Old Town Discovery'
                  : 'Major Sight Seeing: ${matchedDest.highlights.isNotEmpty ? matchedDest.highlights[(day - 1) % matchedDest.highlights.length] : "Iconic Plaza"}',
              location: destinationName,
              notes: 'Enjoy the architecture, history and capture photos.',
              estimatedCost: 25.0,
            ),
            ItineraryActivity(
              time: '02:00 PM',
              title: 'Regional Gastronomy Lunch Experience',
              location: 'Popular Food District',
              notes: 'Sample signature dishes and meet local chefs.',
              estimatedCost: 30.0,
            ),
            ItineraryActivity(
              time: '06:30 PM',
              title: 'Sunset View & Evening Stroll',
              location: 'Panoramic Viewpoint / Waterfront',
              notes: 'Relax and unwind with panoramic views and dinner.',
              estimatedCost: 45.0,
            ),
          ],
        ),
      );
    }

    final newTrip = TripPlan(
      id: 'trip_${DateTime.now().millisecondsSinceEpoch}',
      title: '$destinationName Adventure',
      destinationName: destinationName,
      country: matchedDest.country,
      imageUrl: matchedDest.imageUrl,
      startDate: _startDate,
      endDate: _endDate,
      budget: _customBudget,
      budgetTier: _budgetTier,
      interests: _selectedInterests.toList(),
      travelerType: _travelerType,
      travelersCount: _travelersCount,
      days: generatedDays,
      status: 'Upcoming',
    );

    widget.appState.addTrip(newTrip);

    // Switch to My Trips tab
    _tabController.animateTo(1);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🎉 Your customized trip to $destinationName has been created!'),
        backgroundColor: Colors.teal.shade700,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showTripDetails(TripPlan trip) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Container(
                    width: 44,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                trip.title,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${trip.destinationName}, ${trip.country} • ${trip.durationInDays} Days',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.all(20),
                      itemCount: trip.days.length,
                      itemBuilder: (context, dayIdx) {
                        final day = trip.days[dayIdx];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: theme.cardColor,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.withAlpha(40)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 14,
                                    backgroundColor: theme.colorScheme.primary,
                                    child: Text(
                                      '${day.dayNumber}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Day ${day.dayNumber}: ${day.title}',
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              ...day.activities.map((act) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: theme.colorScheme.secondary.withAlpha(25),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          act.time,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: theme.colorScheme.secondary,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              act.title,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              act.notes,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey.shade600,
                                              ),
                                            ),
                                            if (act.estimatedCost > 0)
                                              Text(
                                                'Est: \$${act.estimatedCost.toInt()}',
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.green,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Planner'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor: Colors.grey,
          indicatorColor: theme.colorScheme.primary,
          tabs: [
            const Tab(icon: Icon(Icons.edit_calendar), text: 'Plan New Trip'),
            Tab(
              icon: const Icon(Icons.checklist),
              text: 'My Trips (${widget.appState.trips.length})',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // TAB 1: NEW TRIP CREATION
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '1. Select Destination',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _selectedDestination,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.place_outlined),
                  ),
                  items: widget.appState.destinations.map((d) {
                    return DropdownMenuItem(
                      value: d.name,
                      child: Text('${d.name} (${d.country})'),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _selectedDestination = val;
                        _customDestination = '';
                      });
                    }
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  onChanged: (val) {
                    setState(() {
                      _customDestination = val;
                    });
                  },
                  decoration: const InputDecoration(
                    hintText: 'Or enter custom destination (city/country)',
                    prefixIcon: Icon(Icons.add_location_alt_outlined),
                  ),
                ),
                const SizedBox(height: 24),

                // Travel Dates
                const Text(
                  '2. Travel Dates & Duration',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: _selectDateRange,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(14),
                      color: theme.cardColor,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.calendar_month, color: theme.colorScheme.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_startDate.month}/${_startDate.day}/${_startDate.year}  ➔  ${_endDate.month}/${_endDate.day}/${_endDate.year}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              Text(
                                '${_endDate.difference(_startDate).inDays + 1} Days Travel Duration',
                                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.edit, size: 18, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Budget Selector
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '3. Budget Tier & Amount',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '\$${_customBudget.toInt()}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: ['Budget', 'Moderate', 'Luxury'].map((tier) {
                    final isSel = _budgetTier == tier;
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          label: Center(child: Text(tier)),
                          selected: isSel,
                          selectedColor: theme.colorScheme.primary,
                          labelStyle: TextStyle(
                            color: isSel ? Colors.white : null,
                            fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                          ),
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _budgetTier = tier;
                                if (tier == 'Budget') _customBudget = 800;
                                if (tier == 'Moderate') _customBudget = 1800;
                                if (tier == 'Luxury') _customBudget = 3500;
                              });
                            }
                          },
                        ),
                      ),
                    );
                  }).toList(),
                ),
                Slider(
                  value: _customBudget,
                  min: 300,
                  max: 8000,
                  divisions: 77,
                  label: '\$${_customBudget.toInt()}',
                  onChanged: (val) {
                    setState(() {
                      _customBudget = val;
                    });
                  },
                ),
                const SizedBox(height: 24),

                // Travelers
                const Text(
                  '4. Companions',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Row(
                  children: ['Solo', 'Couple', 'Family', 'Friends'].map((t) {
                    final isSel = _travelerType == t;
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        child: ChoiceChip(
                          label: Center(child: Text(t, style: const TextStyle(fontSize: 12))),
                          selected: isSel,
                          selectedColor: theme.colorScheme.secondary,
                          labelStyle: TextStyle(
                            color: isSel ? Colors.white : null,
                            fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                          ),
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _travelerType = t;
                                if (t == 'Solo') _travelersCount = 1;
                                if (t == 'Couple') _travelersCount = 2;
                                if (t == 'Family') _travelersCount = 4;
                                if (t == 'Friends') _travelersCount = 3;
                              });
                            }
                          },
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                // Interests
                const Text(
                  '5. Travel Interests & Vibe',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _availableInterests.map((interest) {
                    final isSel = _selectedInterests.contains(interest);
                    return FilterChip(
                      label: Text(interest),
                      selected: isSel,
                      showCheckmark: false,
                      selectedColor: theme.colorScheme.primary.withAlpha(40),
                      labelStyle: TextStyle(
                        color: isSel ? theme.colorScheme.primary : null,
                        fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                        fontSize: 12,
                      ),
                      onSelected: (val) {
                        setState(() {
                          if (val) {
                            _selectedInterests.add(interest);
                          } else {
                            if (_selectedInterests.length > 1) {
                              _selectedInterests.remove(interest);
                            }
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 32),

                // Generate Plan Action
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _generateTripPlan,
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('Generate Smart Travel Plan'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),

          // TAB 2: MY PLANNED TRIPS
          widget.appState.trips.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.airplanemode_inactive, size: 60, color: Colors.grey),
                      const SizedBox(height: 16),
                      const Text(
                        'No Planned Trips Found',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Use the "Plan New Trip" tab to create your first itinerary.',
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => _tabController.animateTo(0),
                        child: const Text('Plan a Trip Now'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: widget.appState.trips.length,
                  itemBuilder: (context, index) {
                    final trip = widget.appState.trips[index];
                    return TripCard(
                      trip: trip,
                      onTap: () => _showTripDetails(trip),
                      onDelete: () {
                        widget.appState.deleteTrip(trip.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Removed ${trip.title}')),
                        );
                      },
                    );
                  },
                ),
        ],
      ),
    );
  }
}

