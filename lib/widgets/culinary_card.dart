import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_provider.dart';
import '../models/destination.dart';
import '../screens/culinary_detail_screen.dart';
import '../theme/app_theme.dart';

class CulinaryCard extends StatelessWidget {
  final CulinarySpot spot;
  final bool isHorizontal;

  const CulinaryCard({
    super.key,
    required this.spot,
    this.isHorizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CulinaryDetailScreen(spot: spot),
          ),
        );
      },
      child: isHorizontal
          ? _buildHorizontalCard(context)
          : _buildVerticalCard(context),
    );
  }

  Widget _buildHorizontalCard(BuildContext context) {
    return Container(
      width: 178,
      decoration: _cardDecoration(),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 118,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                _buildImage(),
                _buildImageOverlay(),
                Positioned(
                  top: 9,
                  left: 9,
                  child: _TypeBadge(label: _shortType(spot.type)),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: _CulinaryFavoriteButton(spotId: spot.id),
                ),
                Positioned(
                  bottom: 9,
                  left: 9,
                  child: _RatingPill(rating: spot.rating),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  spot.name,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.textDark,
                    height: 1.18,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 7),
                _IconText(
                  icon: Icons.place_rounded,
                  text: _shortAddress(spot.address),
                  fontSize: 10.5,
                ),
                const SizedBox(height: 7),
                _IconText(
                  icon: Icons.payments_rounded,
                  text: spot.priceRange,
                  fontSize: 10.5,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: _cardDecoration(),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          SizedBox(
            width: 118,
            height: 136,
            child: Stack(
              fit: StackFit.expand,
              children: [
                _buildImage(),
                _buildImageOverlay(),
                Positioned(
                  top: 9,
                  left: 9,
                  child: _TypeBadge(label: _shortType(spot.type)),
                ),
                Positioned(
                  bottom: 9,
                  left: 9,
                  child: _RatingPill(rating: spot.rating),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(13, 12, 10, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          spot.name,
                          style: const TextStyle(
                            fontSize: 15.3,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.textDark,
                            height: 1.15,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 6),
                      _CulinaryFavoriteButton(spotId: spot.id),
                    ],
                  ),
                  const SizedBox(height: 7),
                  _IconText(
                    icon: Icons.place_rounded,
                    text: _shortAddress(spot.address),
                    fontSize: 11,
                  ),
                  const SizedBox(height: 8),
                  _MenuChips(menu: spot.menu),
                  const SizedBox(height: 9),
                  Row(
                    children: [
                      Expanded(
                        child: _IconText(
                          icon: Icons.payments_rounded,
                          text: spot.priceRange,
                          fontSize: 10.5,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFC1121F).withOpacity(0.08),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'Detail',
                          style: TextStyle(
                            color: Color(0xFFC1121F),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _shortType(String type) {
    return type
        .replaceAll('Kuliner ', '')
        .replaceAll('Oleh-oleh Khas', 'Oleh-oleh');
  }

  String _shortAddress(String address) {
    final first = address.split(',').first.trim();
    return first.isEmpty ? address : first;
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: Colors.black.withOpacity(0.035)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.055),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  Widget _buildImage() {
    return Image.network(
      spot.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _ImageFallback(
        title: _shortType(spot.type),
      ),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;

        return _ImageFallback(
          title: _shortType(spot.type),
          isLoading: true,
        );
      },
    );
  }

  Widget _buildImageOverlay() {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withOpacity(0.04),
            Colors.black.withOpacity(0.42),
          ],
        ),
      ),
    );
  }
}

class _TypeBadge extends StatelessWidget {
  final String label;

  const _TypeBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 118),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFC1121F).withOpacity(0.92),
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _MenuChips extends StatelessWidget {
  final List<String> menu;

  const _MenuChips({required this.menu});

  @override
  Widget build(BuildContext context) {
    final items = menu.take(2).toList();

    if (items.isEmpty) {
      return const SizedBox(height: 27);
    }

    return SizedBox(
      height: 27,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 5),
        itemBuilder: (_, index) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE8D6),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              items[index],
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF7F4F24),
                fontWeight: FontWeight.w800,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RatingPill extends StatelessWidget {
  final double rating;

  const _RatingPill({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.94),
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.star_rounded,
            size: 14,
            color: Color(0xFFFFB703),
          ),
          const SizedBox(width: 3),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              color: AppTheme.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _IconText extends StatelessWidget {
  final IconData icon;
  final String text;
  final double fontSize;

  const _IconText({
    required this.icon,
    required this.text,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: fontSize + 3,
          color: AppTheme.textLight,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              color: AppTheme.textLight,
              height: 1.15,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _CulinaryFavoriteButton extends StatelessWidget {
  final String spotId;

  const _CulinaryFavoriteButton({required this.spotId});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final isFavorite = provider.isCulinaryFavorite(spotId);

        return Material(
          color: Colors.transparent,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => provider.toggleCulinaryFavorite(spotId),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.96),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.13),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color:
                    isFavorite ? const Color(0xFFE63946) : AppTheme.textLight,
                size: 18,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ImageFallback extends StatelessWidget {
  final String title;
  final bool isLoading;

  const _ImageFallback({
    required this.title,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFE8D6),
            Color(0xFFDDB892),
          ],
        ),
      ),
      child: Center(
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: Color(0xFF7F4F24),
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.restaurant_rounded,
                    size: 38,
                    color: Color(0xFF7F4F24),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF7F4F24),
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
      ),
    );
  }
}
