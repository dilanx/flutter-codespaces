import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/camping_type.dart';
import '../services/api_service.dart'; // This will be created in T007

class CampsiteProvider with ChangeNotifier {
  final _apiService = ApiService(); // Will be created later
  Box<CampingType>? _campsiteBox;

  List<CampingType> _campsites = [];
  List<CampingType> get campsites => _campsites;

  @visibleForTesting
  set campsites(List<CampingType> value) {
    _campsites = value;
    notifyListeners();
  }

  List<CampingType> _featuredCampsites = [];
  List<CampingType> get featuredCampsites => _featuredCampsites;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  CampsiteProvider({bool init = true}) {
    if (init) {
      _init();
    }
  }

  Future<void> _init() async {
    _campsiteBox = await Hive.openBox<CampingType>('campsites');
    await fetchCampsites();
    await fetchFeaturedCampsites();
  }

  Future<void> fetchFeaturedCampsites() async {
    _isLoading = true;
    notifyListeners();

    try {
      _featuredCampsites = await _apiService.fetchFeaturedCampsites();
    } catch (e) {
      debugPrint('Error fetching featured campsites: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  CampingType? findById(String id) {
    try {
      return _campsites.firstWhere((camp) => camp.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> fetchCampsites() async {
    _isLoading = true;
    notifyListeners();

    // Try fetching from cache first
    if (_campsiteBox!.isNotEmpty) {
      _campsites = _campsiteBox!.values.toList();
    }

    // Then fetch from API
    try {
      final apiCampsites = await _apiService.fetchCampsites();
      _campsites = apiCampsites;
      // Update cache
      await _campsiteBox!.clear();
      for (var campsite in _campsites) {
        _campsiteBox!.put(campsite.id, campsite);
      }
    } catch (e) {
      // Handle API error, rely on cache if available
      debugPrint('Error fetching campsites: $e');
    }

    _isLoading = false;
    notifyListeners();
    // void filterCampsites({double? maxPrice}) {
  //   if (maxPrice != null) {
  //     _campsites = _campsites.where((c) => c.price <= maxPrice).toList();
  //     notifyListeners();
  //   }
  // }
}

}