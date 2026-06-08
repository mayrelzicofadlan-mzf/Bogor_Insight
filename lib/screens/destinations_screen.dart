import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/bogor_data.dart';
import '../models/app_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/destination_card.dart';
import 'search_screen.dart';

class DestinationsScreen extends StatefulWidget {
  const DestinationsScreen({super.key});

  @override
  State<DestinationsScreen> createState() => _DestinationsScreenState();
}

class _DestinationsScreenState extends State<DestinationsScreen> {
  bool _isGridView = true;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final categories = BogorData.destinationCategories;
    final destinations = provider.destinations;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text(
          'Wisata Bogor',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Cari',
            icon: const Icon(Icons.search_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              );
            },
          ),
          IconButton(
            tooltip: _isGridView ? 'Tampilan list' : 'Tampilan grid',
            icon: Icon(
              _isGridView ? Icons.view_list_rounded : Icons.grid_view_rounded,
            ),
            onPressed: () {
              setState(() => _isGridView = !_isGridView);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildHeader(destinations.length),
          _buildCategoryChips(
            provider: provider,
            categories: categories,
          ),
          _buildResultInfo(
            total: destinations.length,
            isGridView: _isGridView,
          ),
          Expanded(
            child: destinations.isEmpty
                ? _buildEmptyState()
                : _isGridView
                    ? GridView.builder(
                        padding: const EdgeInsets.fromLTRB(12, 6, 12, 96),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.78,
                        ),
                        itemCount: destinations.length,
                        itemBuilder: (context, index) {
                          return DestinationCard(
                            destination: destinations[index],
                            isGrid: true,
                          );
                        },
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(0, 6, 0, 96),
                        itemCount: destinations.length,
                        itemBuilder: (context, index) {
                          return DestinationCard(
                            destination: destinations[index],
                            isGrid: false,
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(int totalDestinations) {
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
                Icons.terrain_rounded,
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
                    'Jelajahi Wisata Bogor',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$totalDestinations destinasi siap kamu kunjungi.',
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

  Widget _buildCategoryChips({
    required AppProvider provider,
    required List<String> categories,
  }) {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 4),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = provider.selectedCategory == category;

          return GestureDetector(
            onTap: () => provider.setCategory(category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryGreen : Colors.white,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: isSelected
                      ? AppTheme.primaryGreen
                      : AppTheme.primaryGreen.withOpacity(0.12),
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
                  category,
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

  Widget _buildResultInfo({
    required int total,
    required bool isGridView,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
      child: Row(
        children: [
          Text(
            '$total destinasi ditemukan',
            style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
          const Spacer(),
          Icon(
            isGridView ? Icons.grid_view_rounded : Icons.view_list_rounded,
            color: AppTheme.textLight,
            size: 15,
          ),
          const SizedBox(width: 5),
          Text(
            isGridView ? 'Grid' : 'List',
            style: const TextStyle(
              color: AppTheme.textLight,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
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
                Icons.travel_explore_rounded,
                color: AppTheme.primaryGreen,
                size: 42,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Destinasi tidak ditemukan',
              style: TextStyle(
                color: AppTheme.textDark,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Coba pilih kategori lain untuk melihat destinasi wisata Bogor.',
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
