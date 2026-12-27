import 'dart:convert';

import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/features/home/models/event_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EventsProvider extends ChangeNotifier {
  static const String _favoritesKey = 'favorite_event_ids';
  static const String _customEventsKey = 'custom_events';
  static const String _deletedEventsKey = 'deleted_event_ids';

  final SharedPreferences? _injectedPrefs;

  String _selectedCategoryId = 'all';
  late List<EventModel> _events;
  Set<String> _deletedIds = {};

  EventsProvider({SharedPreferences? prefs}) : _injectedPrefs = prefs {
    _events = List<EventModel>.from(_seedEvents);
  }

  Future<SharedPreferences> get _prefs async =>
      _injectedPrefs ?? await SharedPreferences.getInstance();

  static final List<EventModel> _seedEvents = [
    EventModel(
      id: '1',
      title: 'Birthday Party',
      description: 'This is a Birthday Party',
      bgImageLight: AppAssets.birthdayBgCardLight,
      bgImageDark: AppAssets.birthdayBgCardDark,
      date: DateTime(2026, 11, 21),
      category: 'birthday',
      isFavorite: true,
    ),
    EventModel(
      id: '2',
      title: 'Meeting',
      description: 'Meeting for Updating The Development Method',
      bgImageLight: AppAssets.meetingBgCardLight,
      bgImageDark: AppAssets.meetingBgCardDark,
      date: DateTime(2026, 11, 22),
      category: 'meeting',
    ),
    EventModel(
      id: '3',
      title: 'Exhibition',
      description: 'International Art Exhibition 2026',
      bgImageLight: AppAssets.exhibitionBgCardLight,
      bgImageDark: AppAssets.exhibitionBgCardDark,
      date: DateTime(2026, 11, 22),
      category: 'exhibition',
    ),
    EventModel(
      id: '4',
      title: 'Holiday',
      description: 'Summer Holiday Gathering',
      bgImageLight: AppAssets.holidayBgCardLight,
      bgImageDark: AppAssets.holidayBgCardDark,
      date: DateTime(2026, 11, 25),
      category: 'holiday',
    ),
    EventModel(
      id: '5',
      title: 'Sports',
      description: 'Annual Sports Day & Tournament',
      bgImageLight: AppAssets.sportsBgCardLight,
      bgImageDark: AppAssets.sportsBgCardDark,
      date: DateTime(2026, 12, 15),
      category: 'sport',
    ),
    EventModel(
      id: '6',
      title: 'Gaming',
      description: 'Gaming Night & Esports Competition',
      bgImageLight: AppAssets.gamingBgCardLight,
      bgImageDark: AppAssets.gamingBgCardDark,
      date: DateTime(2026, 12, 18),
      category: 'gaming',
    ),
    EventModel(
      id: '7',
      title: 'Work Shop',
      description: 'Creative Skills Workshop & Hands-on Training',
      bgImageLight: AppAssets.workshopBgCardLight,
      bgImageDark: AppAssets.workshopBgCardDark,
      date: DateTime(2026, 12, 20),
      category: 'workshop',
    ),
    EventModel(
      id: '8',
      title: 'Book Club',
      description: 'Monthly Book Club Reading & Discussion',
      bgImageLight: AppAssets.bookClubBgCardLight,
      bgImageDark: AppAssets.bookClubBgCardDark,
      date: DateTime(2026, 12, 28),
      category: 'bookClub',
    ),
  ];

  static final Set<String> _seedIds = _seedEvents.map((e) => e.id).toSet();

  String get selectedCategoryId => _selectedCategoryId;

  List<EventModel> get allEvents => List.unmodifiable(_events);

  List<EventModel> get favoriteEvents =>
      _events.where((e) => e.isFavorite).toList();

  List<EventModel> get filteredEvents {
    if (_selectedCategoryId == 'all' || _selectedCategoryId.isEmpty) {
      return List.unmodifiable(_events);
    }
    return _events.where((e) => e.category == _selectedCategoryId).toList();
  }

  Future<void> loadEvents() async {
    final prefs = await _prefs;

    // Load deleted seed IDs
    _deletedIds = (prefs.getStringList(_deletedEventsKey) ?? const []).toSet();

    // Load custom events added by user
    final customRaw = prefs.getStringList(_customEventsKey) ?? const [];
    final customEvents = customRaw
        .map(
          (item) => EventModel.fromJson(
            jsonDecode(item) as Map<String, dynamic>,
          ),
        )
        .toList();

    // Load favorites (preserve default seed favorite only on first launch)
    final savedFavorites = prefs.getStringList(_favoritesKey);
    final favoriteIds = savedFavorites != null
        ? savedFavorites.toSet()
        : _seedEvents.where((e) => e.isFavorite).map((e) => e.id).toSet();

    final visibleSeeds = _seedEvents
        .where((e) => !_deletedIds.contains(e.id))
        .toList();

    _events = [...customEvents, ...visibleSeeds]
        .map((e) => e.copyWith(isFavorite: favoriteIds.contains(e.id)))
        .toList();

    notifyListeners();
  }

  void setSelectedCategory(String categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  Future<void> toggleFavorite(String eventId) async {
    final index = _events.indexWhere((e) => e.id == eventId);
    if (index == -1) return;

    final current = _events[index];
    _events[index] = current.copyWith(isFavorite: !current.isFavorite);
    notifyListeners();
    await _persist();
  }

  Future<void> addEvent(EventModel event) async {
    _events.insert(0, event);
    notifyListeners();
    await _persist();
  }

  Future<void> removeEvent(String eventId) async {
    _events.removeWhere((e) => e.id == eventId);
    if (_seedIds.contains(eventId)) {
      _deletedIds.add(eventId);
    }
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    final prefs = await _prefs;
    final favoriteIds =
        _events.where((e) => e.isFavorite).map((e) => e.id).toList();
    final customEvents = _events
        .where((e) => !_seedIds.contains(e.id))
        .map((e) => jsonEncode(e.toJson()))
        .toList();

    await prefs.setStringList(_favoritesKey, favoriteIds);
    await prefs.setStringList(_customEventsKey, customEvents);
    await prefs.setStringList(_deletedEventsKey, _deletedIds.toList());
  }
}
