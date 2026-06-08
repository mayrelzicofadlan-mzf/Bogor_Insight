import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/destination.dart';
import '../data/bogor_data.dart';

class AppProvider extends ChangeNotifier {
  static const String _favoriteDestinationsKey = 'favorite_destinations';
  static const String _favoriteCulinaryKey = 'favorite_culinary';

  List<Destination> _destinations = List.from(BogorData.destinations);
  List<CulinarySpot> _culinarySpots = List.from(BogorData.culinarySpots);

  String _searchQuery = '';
  String _selectedCategory = 'Semua';
  int _currentNavIndex = 0;
  bool _isSearching = false;
  bool _isLoadingFavorites = true;

  AppProvider() {
    _loadFavorites();
  }

  List<Destination> get destinations => _selectedCategory == 'Semua'
      ? _destinations
      : _destinations.where((d) => d.category == _selectedCategory).toList();

  List<CulinarySpot> get culinarySpots => _culinarySpots;

  List<Destination> get favoriteDestinations =>
      _destinations.where((d) => d.isFavorite).toList();

  List<CulinarySpot> get favoriteCulinary =>
      _culinarySpots.where((c) => c.isFavorite).toList();

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  int get currentNavIndex => _currentNavIndex;
  bool get isSearching => _isSearching;
  bool get isLoadingFavorites => _isLoadingFavorites;

  List<Destination> get searchResults {
    if (_searchQuery.trim().isEmpty) return _destinations;

    final query = _searchQuery.toLowerCase().trim();

    return _destinations.where((d) {
      return d.name.toLowerCase().contains(query) ||
          d.category.toLowerCase().contains(query) ||
          d.description.toLowerCase().contains(query) ||
          d.address.toLowerCase().contains(query) ||
          d.tags.any((tag) => tag.toLowerCase().contains(query));
    }).toList();
  }

  List<CulinarySpot> get culinarySearchResults {
    if (_searchQuery.trim().isEmpty) return _culinarySpots;

    final query = _searchQuery.toLowerCase().trim();

    return _culinarySpots.where((c) {
      return c.name.toLowerCase().contains(query) ||
          c.type.toLowerCase().contains(query) ||
          c.description.toLowerCase().contains(query) ||
          c.address.toLowerCase().contains(query) ||
          c.menu.any((menu) => menu.toLowerCase().contains(query));
    }).toList();
  }

  void setNavIndex(int index) {
    _currentNavIndex = index;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleSearching() {
    _isSearching = !_isSearching;
    if (!_isSearching) _searchQuery = '';
    notifyListeners();
  }

  Future<void> toggleDestinationFavorite(String id) async {
    final index = _destinations.indexWhere((d) => d.id == id);

    if (index == -1) return;

    _destinations[index] = _destinations[index].copyWith(
      isFavorite: !_destinations[index].isFavorite,
    );

    notifyListeners();
    await _saveFavoriteDestinations();
  }

  Future<void> toggleCulinaryFavorite(String id) async {
    final index = _culinarySpots.indexWhere((c) => c.id == id);

    if (index == -1) return;

    _culinarySpots[index] = _culinarySpots[index].copyWith(
      isFavorite: !_culinarySpots[index].isFavorite,
    );

    notifyListeners();
    await _saveFavoriteCulinary();
  }

  bool isDestinationFavorite(String id) {
    return _destinations.any((d) => d.id == id && d.isFavorite);
  }

  bool isCulinaryFavorite(String id) {
    return _culinarySpots.any((c) => c.id == id && c.isFavorite);
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final favoriteDestinationIds =
        prefs.getStringList(_favoriteDestinationsKey) ?? [];

    final favoriteCulinaryIds = prefs.getStringList(_favoriteCulinaryKey) ?? [];

    _destinations = _destinations.map((d) {
      return d.copyWith(
        isFavorite: favoriteDestinationIds.contains(d.id),
      );
    }).toList();

    _culinarySpots = _culinarySpots.map((c) {
      return c.copyWith(
        isFavorite: favoriteCulinaryIds.contains(c.id),
      );
    }).toList();

    _isLoadingFavorites = false;
    notifyListeners();
  }

  Future<void> _saveFavoriteDestinations() async {
    final prefs = await SharedPreferences.getInstance();

    final favoriteIds = favoriteDestinations.map((d) => d.id).toList();

    await prefs.setStringList(_favoriteDestinationsKey, favoriteIds);

    debugPrint('SAVED DESTINATION FAVORITES: $favoriteIds');
  }

  Future<void> _saveFavoriteCulinary() async {
    final prefs = await SharedPreferences.getInstance();

    final favoriteIds = favoriteCulinary.map((c) => c.id).toList();

    await prefs.setStringList(_favoriteCulinaryKey, favoriteIds);

    debugPrint('SAVED CULINARY FAVORITES: $favoriteIds');
  }

  Future<void> clearAllFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_favoriteDestinationsKey);
    await prefs.remove(_favoriteCulinaryKey);

    _destinations = _destinations.map((d) {
      return d.copyWith(isFavorite: false);
    }).toList();

    _culinarySpots = _culinarySpots.map((c) {
      return c.copyWith(isFavorite: false);
    }).toList();

    notifyListeners();
  }
}
