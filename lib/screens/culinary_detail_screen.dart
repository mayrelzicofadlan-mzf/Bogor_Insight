import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/app_provider.dart';
import '../models/destination.dart';
import '../theme/app_theme.dart';

class CulinaryDetailScreen extends StatelessWidget {
  final CulinarySpot spot;

  const CulinaryDetailScreen({
    super.key,
    required this.spot,
  });

  Future<void> _openMaps(BuildContext context) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=${spot.latitude},${spot.longitude}',
    );

    final opened = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Google Maps tidak bisa dibuka.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _shareInfo(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Info ${spot.name} siap dibagikan.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final typeLabel = _shortType(spot.type);

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            elevation: 0,
            backgroundColor: AppTheme.primaryGreen,
            foregroundColor: Colors.white,
            leading: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: _CircleIconButton(
                icon: Icons.arrow_back_rounded,
                onTap: () => Navigator.pop(context),
              ),
            ),
            actions: [
              Consumer<AppProvider>(
                builder: (context, provider, _) {
                  final isFavorite = provider.isCulinaryFavorite(spot.id);

                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: _CircleIconButton(
                      icon: isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      iconColor:
                          isFavorite ? const Color(0xFFE63946) : Colors.white,
                      onTap: () => provider.toggleCulinaryFavorite(spot.id),
                    ),
                  );
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _HeroImage(
                spot: spot,
                typeLabel: typeLabel,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -22),
              child: Container(
                decoration: const BoxDecoration(
                  color: AppTheme.background,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 22, 16, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildQuickInfoCard(),
                      const SizedBox(height: 22),
                      const _SectionTitle(
                        title: 'Cerita Rasa',
                        subtitle: 'Kenapa kuliner ini menarik buat dicoba.',
                      ),
                      const SizedBox(height: 10),
                      Text(
                        spot.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.textMedium,
                          height: 1.68,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const _SectionTitle(
                        title: 'Menu Pilihan',
                        subtitle: 'Beberapa menu yang bisa kamu incar.',
                      ),
                      const SizedBox(height: 12),
                      _buildMenuList(),
                      const SizedBox(height: 24),
                      const _SectionTitle(
                        title: 'Detail Tempat',
                        subtitle: 'Cek alamat, jam buka, dan kisaran harga.',
                      ),
                      const SizedBox(height: 12),
                      _InfoCard(
                        icon: Icons.location_on_rounded,
                        title: 'Alamat',
                        value: spot.address,
                      ),
                      const SizedBox(height: 10),
                      _InfoCard(
                        icon: Icons.schedule_rounded,
                        title: 'Jam Operasional',
                        value: spot.operationalHours,
                      ),
                      const SizedBox(height: 10),
                      _InfoCard(
                        icon: Icons.payments_rounded,
                        title: 'Kisaran Harga',
                        value: spot.priceRange,
                      ),
                      const SizedBox(height: 24),
                      _buildActionButtons(context),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickInfoCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: _softCardDecoration(),
      child: Row(
        children: [
          Expanded(
            child: _QuickInfoItem(
              icon: Icons.star_rounded,
              iconColor: const Color(0xFFFFB703),
              value: spot.rating.toStringAsFixed(1),
              label: 'Rating',
            ),
          ),
          const _VerticalDivider(),
          Expanded(
            child: _QuickInfoItem(
              icon: Icons.payments_rounded,
              iconColor: AppTheme.primaryGreen,
              value: _startingPrice(spot.priceRange),
              label: 'Mulai dari',
            ),
          ),
          const _VerticalDivider(),
          Expanded(
            child: _QuickInfoItem(
              icon: Icons.restaurant_menu_rounded,
              iconColor: Color(0xFFC1121F),
              value: '${spot.menu.length}',
              label: 'Menu',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuList() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: spot.menu.map((item) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFFFFE8D6),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: const Color(0xFF7F4F24).withOpacity(0.09),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.restaurant_rounded,
                size: 14,
                color: Color(0xFF7F4F24),
              ),
              const SizedBox(width: 6),
              Text(
                item,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF7F4F24),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _openMaps(context),
            icon: const Icon(Icons.directions_rounded),
            label: const Text(
              'Buka Arah',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryGreen,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        OutlinedButton(
          onPressed: () => _shareInfo(context),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppTheme.primaryGreen,
            side: BorderSide(
              color: AppTheme.primaryGreen.withOpacity(0.35),
            ),
            padding: const EdgeInsets.all(15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
            ),
          ),
          child: const Icon(Icons.share_rounded),
        ),
      ],
    );
  }

  String _shortType(String type) {
    return type
        .replaceAll('Kuliner ', '')
        .replaceAll('Oleh-oleh Khas', 'Oleh-oleh');
  }

  String _startingPrice(String priceRange) {
    final cleaned = priceRange.replaceAll('Rp ', 'Rp');
    final parts = cleaned.split('-');
    if (parts.isEmpty) return priceRange;
    return parts.first.trim();
  }

  BoxDecoration _softCardDecoration() {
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
}

class _HeroImage extends StatelessWidget {
  final CulinarySpot spot;
  final String typeLabel;

  const _HeroImage({
    required this.spot,
    required this.typeLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
          spot.imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _ImageFallback(title: typeLabel),
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;

            return _ImageFallback(
              title: typeLabel,
              isLoading: true,
            );
          },
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.08),
                Colors.black.withOpacity(0.84),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 42,
          left: 20,
          right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeroBadge(label: typeLabel),
              const SizedBox(height: 11),
              Text(
                spot.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                  height: 1.12,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 9),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: Colors.white70,
                    size: 16,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      spot.address,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        height: 1.35,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.36),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.14),
              ),
            ),
            child: Icon(icon, color: iconColor, size: 21),
          ),
        ),
      ),
    );
  }
}

class _HeroBadge extends StatelessWidget {
  final String label;

  const _HeroBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 190),
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFC1121F).withOpacity(0.92),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _QuickInfoItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _QuickInfoItem({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 24),
        const SizedBox(height: 6),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 13.5,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppTheme.textLight,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      width: 1,
      color: AppTheme.divider,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionTitle({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w900,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12.5,
            color: AppTheme.textLight,
            height: 1.35,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: Colors.black.withOpacity(0.035)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE8D6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFF7F4F24), size: 21),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textLight,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.textDark,
                    height: 1.42,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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
            ? const CircularProgressIndicator(
                color: Color(0xFF7F4F24),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.restaurant_rounded,
                    size: 70,
                    color: Color(0xFF7F4F24),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF7F4F24),
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
