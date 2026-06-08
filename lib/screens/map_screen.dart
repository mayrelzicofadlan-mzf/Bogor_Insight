import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/bogor_data.dart';
import '../models/destination.dart';
import '../theme/app_theme.dart';
import 'culinary_detail_screen.dart';
import 'destination_detail_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  String _selectedFilter = 'Semua';
  String _searchQuery = '';

  final List<String> _filters = const ['Semua', 'Wisata', 'Kuliner'];

  List<_PlaceItem> get _allPlaces {
    final destinations = BogorData.destinations
        .map((destination) => _PlaceItem.fromDestination(destination))
        .toList();

    final culinary = BogorData.culinarySpots
        .map((spot) => _PlaceItem.fromCulinary(spot))
        .toList();

    return [...destinations, ...culinary];
  }

  List<_PlaceItem> get _filteredPlaces {
    final query = _searchQuery.toLowerCase().trim();

    return _allPlaces.where((place) {
      final matchesFilter = _selectedFilter == 'Semua' ||
          (_selectedFilter == 'Wisata' &&
              place.type == _PlaceType.destination) ||
          (_selectedFilter == 'Kuliner' && place.type == _PlaceType.culinary);

      final matchesSearch = query.isEmpty ||
          place.name.toLowerCase().contains(query) ||
          place.category.toLowerCase().contains(query) ||
          place.address.toLowerCase().contains(query) ||
          place.description.toLowerCase().contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  Future<void> _openGoogleMaps(_PlaceItem place) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${place.latitude},${place.longitude}',
    );

    final opened = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Google Maps tidak bisa dibuka.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _openDetail(_PlaceItem place) {
    if (place.type == _PlaceType.destination && place.destination != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DestinationDetailScreen(
            destination: place.destination!,
          ),
        ),
      );
      return;
    }

    if (place.type == _PlaceType.culinary && place.culinarySpot != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CulinaryDetailScreen(
            spot: place.culinarySpot!,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final places = _filteredPlaces;
    final totalDestinations = BogorData.destinations.length;
    final totalCulinary = BogorData.culinarySpots.length;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text(
          'Peta Lokasi',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildHeader(
            totalDestinations: totalDestinations,
            totalCulinary: totalCulinary,
          ),
          _buildSearchBox(),
          _buildFilters(),
          _buildResultInfo(places.length),
          Expanded(
            child: places.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 6, 18, 96),
                    itemCount: places.length,
                    itemBuilder: (_, index) {
                      return _buildLocationCard(places[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader({
    required int totalDestinations,
    required int totalCulinary,
  }) {
    return Container(
      width: double.infinity,
      color: AppTheme.primaryGreen,
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.white.withOpacity(0.16),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.16),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.map_rounded,
                color: Colors.white,
                size: 34,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Jelajahi Bogor',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$totalDestinations wisata dan $totalCulinary kuliner tersedia.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.78),
                      fontSize: 12.5,
                      height: 1.35,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBox() {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 14, 18, 8),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: TextField(
        onChanged: (value) {
          setState(() => _searchQuery = value);
        },
        decoration: InputDecoration(
          hintText: 'Cari lokasi wisata atau kuliner...',
          hintStyle: const TextStyle(
            color: AppTheme.textLight,
            fontSize: 13,
          ),
          border: InputBorder.none,
          icon: const Icon(
            Icons.search_rounded,
            color: AppTheme.primaryGreen,
          ),
          suffixIcon: _searchQuery.isEmpty
              ? null
              : IconButton(
                  onPressed: () {
                    setState(() => _searchQuery = '');
                  },
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppTheme.textLight,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, index) {
          final filter = _filters[index];
          final isSelected = _selectedFilter == filter;

          return GestureDetector(
            onTap: () {
              setState(() => _selectedFilter = filter);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryGreen : Colors.white,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: isSelected
                      ? AppTheme.primaryGreen
                      : AppTheme.primaryGreen.withOpacity(0.10),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isSelected ? 0.06 : 0.035),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  filter,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.textDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResultInfo(int total) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 4),
      child: Row(
        children: [
          Text(
            '$total lokasi ditemukan',
            style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
          const Spacer(),
          const Icon(
            Icons.directions_rounded,
            color: AppTheme.textLight,
            size: 15,
          ),
          const SizedBox(width: 5),
          const Text(
            'Buka arah',
            style: TextStyle(
              color: AppTheme.textLight,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationCard(_PlaceItem place) {
    final isDestination = place.type == _PlaceType.destination;

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.045),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _openDetail(place),
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 72,
                height: 92,
                decoration: BoxDecoration(
                  color: isDestination
                      ? AppTheme.primaryGreen.withOpacity(0.12)
                      : Colors.orange.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  isDestination
                      ? Icons.terrain_rounded
                      : Icons.restaurant_rounded,
                  color: isDestination
                      ? AppTheme.primaryGreen
                      : Colors.orange.shade700,
                  size: 32,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _buildTypeBadge(place),
                        const SizedBox(width: 6),
                        _buildRatingBadge(place.rating),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      place.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.place_rounded,
                          color: AppTheme.textLight,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            place.address,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppTheme.textLight,
                              fontSize: 11.5,
                              height: 1.35,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      place.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 36,
                            child: OutlinedButton.icon(
                              onPressed: () => _openDetail(place),
                              icon: const Icon(
                                Icons.info_outline_rounded,
                                size: 15,
                              ),
                              label: const Text('Detail'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.primaryGreen,
                                side: BorderSide(
                                  color:
                                      AppTheme.primaryGreen.withOpacity(0.25),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: SizedBox(
                            height: 36,
                            child: ElevatedButton.icon(
                              onPressed: () => _openGoogleMaps(place),
                              icon: const Icon(
                                Icons.directions_rounded,
                                size: 15,
                              ),
                              label: const Text('Arah'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primaryGreen,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeBadge(_PlaceItem place) {
    final isDestination = place.type == _PlaceType.destination;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: isDestination
            ? AppTheme.primaryGreen.withOpacity(0.12)
            : Colors.orange.withOpacity(0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        place.category,
        style: TextStyle(
          color: isDestination ? AppTheme.primaryGreen : Colors.orange.shade800,
          fontSize: 10.5,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget _buildRatingBadge(double rating) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.star_rounded,
            color: Colors.amber,
            size: 14,
          ),
          const SizedBox(width: 3),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 10.5,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 34),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 86,
              height: 86,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withOpacity(0.10),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Icon(
                Icons.location_off_rounded,
                color: AppTheme.primaryGreen,
                size: 42,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Lokasi tidak ditemukan',
              style: TextStyle(
                color: AppTheme.textDark,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Coba ubah kata kunci pencarian atau pilih filter lainnya.',
              style: TextStyle(
                color: AppTheme.textLight,
                fontSize: 13,
                height: 1.45,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

enum _PlaceType {
  destination,
  culinary,
}

class _PlaceItem {
  final String id;
  final String name;
  final String category;
  final String description;
  final String address;
  final double latitude;
  final double longitude;
  final double rating;
  final _PlaceType type;
  final Destination? destination;
  final CulinarySpot? culinarySpot;

  const _PlaceItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.type,
    this.destination,
    this.culinarySpot,
  });

  factory _PlaceItem.fromDestination(Destination destination) {
    return _PlaceItem(
      id: destination.id,
      name: destination.name,
      category: destination.category,
      description: destination.description,
      address: destination.address,
      latitude: destination.latitude,
      longitude: destination.longitude,
      rating: destination.rating,
      type: _PlaceType.destination,
      destination: destination,
    );
  }

  factory _PlaceItem.fromCulinary(CulinarySpot spot) {
    return _PlaceItem(
      id: spot.id,
      name: spot.name,
      category: spot.type,
      description: spot.description,
      address: spot.address,
      latitude: spot.latitude,
      longitude: spot.longitude,
      rating: spot.rating,
      type: _PlaceType.culinary,
      culinarySpot: spot,
    );
  }
}
