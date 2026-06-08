import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_provider.dart';
import '../models/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/culinary_card.dart';
import '../widgets/destination_card.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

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

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _showDeleteOptions(AppProvider provider) async {
    final totalFavorites =
        provider.favoriteDestinations.length + provider.favoriteCulinary.length;

    if (totalFavorites == 0) {
      _showSnackBar('Belum ada favorit yang bisa dihapus.');
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Kelola Favorit',
                  style: TextStyle(
                    color: AppTheme.textDark,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$totalFavorites tempat tersimpan',
                  style: const TextStyle(
                    color: AppTheme.textLight,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 18),
                _buildOptionTile(
                  icon: Icons.checklist_rounded,
                  title: 'Pilih yang mau dihapus',
                  subtitle: 'Hapus beberapa wisata atau kuliner tertentu.',
                  color: AppTheme.primaryGreen,
                  onTap: () {
                    Navigator.pop(context);
                    _showSelectDeleteDialog(provider);
                  },
                ),
                const SizedBox(height: 10),
                _buildOptionTile(
                  icon: Icons.delete_sweep_rounded,
                  title: 'Hapus semua favorit',
                  subtitle:
                      'Kosongkan seluruh daftar wisata dan kuliner favorit.',
                  color: Colors.redAccent,
                  onTap: () {
                    Navigator.pop(context);
                    _confirmClearAllFavorites(provider);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withOpacity(0.12)),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: color.withOpacity(0.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppTheme.textDark,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppTheme.textLight,
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: color),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmClearAllFavorites(AppProvider provider) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'Hapus semua favorit?',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          content: const Text(
            'Semua wisata dan kuliner yang kamu simpan akan dihapus dari daftar favorit.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Batal'),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Navigator.pop(context, true),
              icon: const Icon(Icons.delete_rounded, size: 18),
              label: const Text('Hapus Semua'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await provider.clearAllFavorites();

      if (!mounted) return;
      _showSnackBar('Semua favorit berhasil dihapus.');
    }
  }

  Future<void> _showSelectDeleteDialog(AppProvider provider) async {
    final selectedDestinationIds = <String>{};
    final selectedCulinaryIds = <String>{};

    final favoriteDestinations = List.of(provider.favoriteDestinations);
    final favoriteCulinary = List.of(provider.favoriteCulinary);

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final totalSelected =
                selectedDestinationIds.length + selectedCulinaryIds.length;

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                'Pilih Favorit',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              content: SizedBox(
                width: double.maxFinite,
                height: 420,
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        totalSelected == 0
                            ? 'Pilih item yang ingin dihapus.'
                            : '$totalSelected item dipilih.',
                        style: const TextStyle(
                          color: AppTheme.primaryGreen,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView(
                        children: [
                          if (favoriteDestinations.isNotEmpty)
                            _buildSelectSectionTitle('Wisata'),
                          ...favoriteDestinations.map((destination) {
                            final isSelected =
                                selectedDestinationIds.contains(destination.id);

                            return CheckboxListTile(
                              value: isSelected,
                              activeColor: AppTheme.primaryGreen,
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                destination.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                ),
                              ),
                              subtitle: Text(
                                destination.category,
                                style: const TextStyle(fontSize: 12),
                              ),
                              onChanged: (value) {
                                setDialogState(() {
                                  if (value == true) {
                                    selectedDestinationIds.add(destination.id);
                                  } else {
                                    selectedDestinationIds
                                        .remove(destination.id);
                                  }
                                });
                              },
                            );
                          }),
                          if (favoriteCulinary.isNotEmpty)
                            _buildSelectSectionTitle('Kuliner'),
                          ...favoriteCulinary.map((spot) {
                            final isSelected =
                                selectedCulinaryIds.contains(spot.id);

                            return CheckboxListTile(
                              value: isSelected,
                              activeColor: AppTheme.primaryGreen,
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                spot.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                ),
                              ),
                              subtitle: Text(
                                spot.type,
                                style: const TextStyle(fontSize: 12),
                              ),
                              onChanged: (value) {
                                setDialogState(() {
                                  if (value == true) {
                                    selectedCulinaryIds.add(spot.id);
                                  } else {
                                    selectedCulinaryIds.remove(spot.id);
                                  }
                                });
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Batal'),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        totalSelected == 0 ? Colors.grey : Colors.redAccent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: totalSelected == 0
                      ? null
                      : () async {
                          for (final id in selectedDestinationIds) {
                            await provider.toggleDestinationFavorite(id);
                          }

                          for (final id in selectedCulinaryIds) {
                            await provider.toggleCulinaryFavorite(id);
                          }

                          if (!mounted) return;

                          Navigator.pop(dialogContext);
                          _showSnackBar(
                            '$totalSelected favorit berhasil dihapus.',
                          );
                        },
                  icon: const Icon(Icons.delete_rounded, size: 18),
                  label: const Text('Hapus Terpilih'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildSelectSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 4),
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.primaryGreen,
          fontSize: 13,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Future<void> _confirmLogout(AuthProvider authProvider) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'Keluar dari akun?',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
          content: const Text(
            'Kamu akan kembali ke halaman login. Favorit yang sudah disimpan tetap aman.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Batal'),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryGreen,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Navigator.pop(context, true),
              icon: const Icon(Icons.logout_rounded, size: 18),
              label: const Text('Keluar'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await authProvider.logout();

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (_) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = context.watch<AppProvider>();
    final authProvider = context.watch<AuthProvider>();

    final totalDestinations = appProvider.favoriteDestinations.length;
    final totalCulinary = appProvider.favoriteCulinary.length;
    final totalFavorites = totalDestinations + totalCulinary;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text(
          'Profil',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Kelola favorit',
            onPressed: () => _showDeleteOptions(appProvider),
            icon: const Icon(Icons.delete_sweep_rounded),
          ),
          IconButton(
            tooltip: 'Logout',
            onPressed: () => _confirmLogout(authProvider),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildHeader(
            userName: authProvider.userName,
            userEmail: authProvider.userEmail,
            totalFavorites: totalFavorites,
            totalDestinations: totalDestinations,
            totalCulinary: totalCulinary,
          ),
          _buildAboutApp(),
          _buildTabBar(
            totalDestinations: totalDestinations,
            totalCulinary: totalCulinary,
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                totalDestinations == 0
                    ? _buildEmptyFavorite(
                        title: 'Belum ada wisata favorit',
                        message:
                            'Simpan destinasi yang ingin kamu kunjungi nanti.',
                        icon: Icons.terrain_rounded,
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(0, 12, 0, 96),
                        itemCount: appProvider.favoriteDestinations.length,
                        itemBuilder: (_, index) {
                          return DestinationCard(
                            destination:
                                appProvider.favoriteDestinations[index],
                          );
                        },
                      ),
                totalCulinary == 0
                    ? _buildEmptyFavorite(
                        title: 'Belum ada kuliner favorit',
                        message:
                            'Simpan kuliner yang ingin kamu coba saat main ke Bogor.',
                        icon: Icons.restaurant_menu_rounded,
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(0, 12, 0, 96),
                        itemCount: appProvider.favoriteCulinary.length,
                        itemBuilder: (_, index) {
                          return CulinaryCard(
                            spot: appProvider.favoriteCulinary[index],
                          );
                        },
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader({
    required String userName,
    required String userEmail,
    required int totalFavorites,
    required int totalDestinations,
    required int totalCulinary,
  }) {
    return Container(
      width: double.infinity,
      color: AppTheme.primaryGreen,
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.16)),
        ),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.16),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.35),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.person_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 3),
                  if (userEmail.isNotEmpty)
                    Text(
                      userEmail,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.70),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  const SizedBox(height: 7),
                  Text(
                    totalFavorites == 0
                        ? 'Belum ada tempat tersimpan'
                        : '$totalFavorites tempat tersimpan',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.78),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildMiniStat(
                        icon: Icons.terrain_rounded,
                        label: '$totalDestinations Wisata',
                      ),
                      _buildMiniStat(
                        icon: Icons.restaurant_rounded,
                        label: '$totalCulinary Kuliner',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStat({
    required IconData icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutApp() {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 14, 18, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.explore_rounded,
              color: AppTheme.primaryGreen,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bogor Insight',
                  style: TextStyle(
                    color: AppTheme.textDark,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Kurasi wisata, kuliner, dan hidden gem Bogor dalam satu aplikasi.',
                  style: TextStyle(
                    color: AppTheme.textLight,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen.withOpacity(0.10),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'v1.0',
              style: TextStyle(
                color: AppTheme.primaryGreen,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar({
    required int totalDestinations,
    required int totalCulinary,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 4, 18, 0),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: AppTheme.primaryGreen,
          borderRadius: BorderRadius.circular(999),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: AppTheme.textLight,
        labelStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w800,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
        ),
        tabs: [
          Tab(text: 'Wisata ($totalDestinations)'),
          Tab(text: 'Kuliner ($totalCulinary)'),
        ],
      ),
    );
  }

  Widget _buildEmptyFavorite({
    required String title,
    required String message,
    required IconData icon,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 34),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 82,
              height: 82,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withOpacity(0.10),
                borderRadius: BorderRadius.circular(26),
              ),
              child: Icon(
                icon,
                size: 40,
                color: AppTheme.primaryGreen,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(
                color: AppTheme.textDark,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: const TextStyle(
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
