// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../models/trip_plan.dart';
import '../models/chat_message.dart';
import '../models/user_profile.dart';
import 'mock_data.dart';

class AppState extends ChangeNotifier {
  bool _isAuthenticated = false;
  UserProfile _user = MockData.defaultUser;
  final List<Destination> _destinations = List.from(MockData.initialDestinations);
  final List<TripPlan> _trips = List.from(MockData.initialTrips);
  List<ChatMessage> _chatMessages = List.from(MockData.initialChatMessages);
  int _currentNavIndex = 0;
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  String _selectedCurrency = 'USD (\$)';

  // Registered user accounts map
  final Map<String, ({String name, String password, String travelStyle, String avatarUrl})> _registeredUsers = {};

  // Getters
  bool get isAuthenticated => _isAuthenticated;
  UserProfile get user => _user;
  List<Destination> get destinations => _destinations;
  List<TripPlan> get trips => _trips;
  List<ChatMessage> get chatMessages => _chatMessages;
  int get currentNavIndex => _currentNavIndex;
  bool get isDarkMode => _isDarkMode;
  bool get notificationsEnabled => _notificationsEnabled;
  String get selectedCurrency => _selectedCurrency;

  List<Destination> get favoriteDestinations =>
      _destinations.where((d) => d.isFavorite).toList();

  int get totalBudgetManaged {
    double total = 0;
    for (var trip in _trips) {
      total += trip.budget;
    }
    return total.toInt();
  }

  void setNavIndex(int index) {
    _currentNavIndex = index;
    notifyListeners();
  }

  void toggleFavorite(String destinationId) {
    final index = _destinations.indexWhere((d) => d.id == destinationId);
    if (index != -1) {
      final item = _destinations[index];
      _destinations[index] = item.copyWith(isFavorite: !item.isFavorite);
      _user = _user.copyWith(
        savedPlaces: _destinations.where((d) => d.isFavorite).length,
      );
      notifyListeners();
    }
  }

  void addTrip(TripPlan trip) {
    _trips.insert(0, trip);
    _user = _user.copyWith(
      tripsPlanned: _trips.length,
    );
    notifyListeners();
  }

  void deleteTrip(String tripId) {
    _trips.removeWhere((t) => t.id == tripId);
    _user = _user.copyWith(
      tripsPlanned: _trips.length,
    );
    notifyListeners();
  }

  void sendChatMessage(String userText) {
    if (userText.trim().isEmpty) return;

    final userMessage = ChatMessage(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      text: userText.trim(),
      isUser: true,
      timestamp: DateTime.now(),
    );

    _chatMessages.add(userMessage);
    notifyListeners();

    // Generate bot reply with brief realistic delay
    Future.delayed(const Duration(milliseconds: 600), () {
      final replyText = MockData.getBotResponse(userText);
      final botMessage = ChatMessage(
        id: 'bot_${DateTime.now().millisecondsSinceEpoch}',
        text: replyText,
        isUser: false,
        timestamp: DateTime.now(),
      );
      _chatMessages.add(botMessage);
      notifyListeners();
    });
  }

  void clearChat() {
    _chatMessages = [
      ChatMessage(
        id: 'bot_fresh',
        text: 'Chat history cleared. How can I help plan your next trip?',
        isUser: false,
        timestamp: DateTime.now(),
        quickReplies: MockData.commonQuestions.sublist(0, 3),
      ),
    ];
    notifyListeners();
  }

  bool login(String email, String password) {
    final cleanEmail = email.trim();
    if (cleanEmail.isNotEmpty && password.isNotEmpty) {
      final key = cleanEmail.toLowerCase();
      if (_registeredUsers.containsKey(key)) {
        final reg = _registeredUsers[key]!;
        if (reg.password != password) {
          return false;
        }
        _isAuthenticated = true;
        _user = UserProfile(
          id: 'user_${DateTime.now().millisecondsSinceEpoch}',
          name: reg.name,
          email: cleanEmail,
          avatarUrl: reg.avatarUrl,
          travelStyle: reg.travelStyle,
          memberTier: 'New Explorer',
          tripsPlanned: _trips.length,
          countriesVisited: 0,
          savedPlaces: _destinations.where((d) => d.isFavorite).length,
        );
        notifyListeners();
        return true;
      }

      // Allow login for valid credentials
      _isAuthenticated = true;
      final derivedName = cleanEmail.split('@').first.replaceAll(RegExp(r'[._]'), ' ').trim();
      final formattedName = derivedName.isNotEmpty
          ? derivedName.split(' ').map((w) => w.isNotEmpty ? '${w[0].toUpperCase()}${w.substring(1)}' : '').join(' ')
          : 'Traveler';

      _user = UserProfile(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: formattedName,
        email: cleanEmail,
        avatarUrl: '', // No default profile picture
        travelStyle: 'Solo Explorer',
        memberTier: 'New Explorer',
        tripsPlanned: _trips.length,
        countriesVisited: 0,
        savedPlaces: _destinations.where((d) => d.isFavorite).length,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  bool signup({
    required String name,
    required String email,
    required String password,
    required String travelStyle,
  }) {
    final cleanName = name.trim();
    final cleanEmail = email.trim();
    if (cleanName.isNotEmpty && cleanEmail.isNotEmpty && password.isNotEmpty) {
      _isAuthenticated = true;
      final style = travelStyle.isNotEmpty ? travelStyle : 'Solo Explorer';
      _registeredUsers[cleanEmail.toLowerCase()] = (
        name: cleanName,
        password: password,
        travelStyle: style,
        avatarUrl: '', // No default profile picture
      );
      _user = UserProfile(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: cleanName,
        email: cleanEmail,
        avatarUrl: '', // No default profile picture
        travelStyle: style,
        memberTier: 'New Explorer',
        tripsPlanned: _trips.length,
        countriesVisited: 0,
        savedPlaces: _destinations.where((d) => d.isFavorite).length,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isAuthenticated = false;
    _currentNavIndex = 0;
    _user = MockData.defaultUser;
    notifyListeners();
  }

  void updateProfile({
    String? name,
    String? email,
    String? avatarUrl,
    String? travelStyle,
  }) {
    _user = _user.copyWith(
      name: name,
      email: email,
      avatarUrl: avatarUrl,
      travelStyle: travelStyle,
    );
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void toggleNotifications() {
    _notificationsEnabled = !_notificationsEnabled;
    notifyListeners();
  }

  void setCurrency(String currency) {
    _selectedCurrency = currency;
    notifyListeners();
  }
}

