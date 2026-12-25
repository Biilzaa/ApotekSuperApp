import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/db/app_database.dart';
import '../../core/providers/database_provider.dart';
import '../../features/auth/providers/auth_providers.dart';
import '../../features/produk/providers/produk_providers.dart';
import '../theme/app_tokens.dart';
import 'tactile_surface.dart';

/// Kerangka navigasi responsif Mode Terang Bento Taktil Apotek SuperApp.
///
/// - **Tablet (`width >= 720px`)**: *Tactile Top Navigation Bar* sesuai
///   `concept_bento_taktil_kaya_elemen.html` dengan kotak logo `mint`,
///   nama outlet dari [currentOutletProvider], deretan tab pil taktil,
///   pil `Scanner BT Siap`, pil status sinkronisasi lokal/outbox, dan profil
///   petugas aktif beserta tombol `Ganti Petugas`.
/// - **HP (`width < 720px`)**: Top bar kompak + Bottom Navigation Bar taktil
///   berukuran sentuh nyaman (`>= 48px`) tanpa risiko overflow horizontal.
class AppShell extends ConsumerWidget {
  const AppShell({
    required this.currentPath,
    required this.child,
    required this.onNavigate,
    super.key,
  });

  final String currentPath;
  final Widget child;
  final ValueChanged<String> onNavigate;

  bool _isPathActive(String targetPath) {
    if (targetPath == '/obat') {
      return currentPath == '/' ||
          currentPath == '/obat' ||
          currentPath.startsWith('/obat/');
    }
    return currentPath == targetPath || currentPath.startsWith('$targetPath/');
  }

  static String _initialsOf(String rawName) {
    final parts = rawName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList(growable: false);
    if (parts.isEmpty) return 'AP';
    if (parts.length == 1) {
      final word = parts.first.toUpperCase();
      return word.length >= 2 ? word.substring(0, 2) : word;
    }
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final outletAsync = ref.watch(currentOutletProvider);
    final outboxCountAsync = ref.watch(pendingOutboxCountProvider);
    final pendingApprovalAsync = ref.watch(pendingPersetujuanCountProvider);
    final currentUser = ref.watch(currentUserProvider);

    final outletName =
        outletAsync.valueOrNull?.nama ?? AppConstants.defaultOutletName;
    final pendingOutboxCount = outboxCountAsync.valueOrNull ?? 0;
    final pendingApprovalCount = pendingApprovalAsync.valueOrNull ?? 0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth >= AppTokens.tabletBreakpoint;
        final isWideSingleRow = constraints.maxWidth >= 1440.0;

        if (isTablet) {
          return Scaffold(
            backgroundColor: AppTokens.paper,
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _TabletTopBar(
                    outletName: outletName,
                    isSingleRow: isWideSingleRow,
                    pendingOutboxCount: pendingOutboxCount,
                    pendingApprovalCount: pendingApprovalCount,
                    currentUser: currentUser,
                    isPathActive: _isPathActive,
                    onNavigate: onNavigate,
                    onLogout: () =>
                        ref.read(currentUserProvider.notifier).logout(),
                  ),
                  Expanded(child: child),
                ],
              ),
            ),
          );
        }

        // Mode HP (< 720px): Top Bar Kompak + Bottom Navigation Bar Taktil
        return Scaffold(
          backgroundColor: AppTokens.paper,
          body: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _MobileCompactTopBar(
                  outletName: outletName,
                  pendingOutboxCount: pendingOutboxCount,
                  currentUser: currentUser,
                  onLogout: () =>
                      ref.read(currentUserProvider.notifier).logout(),
                ),
                Expanded(child: child),
              ],
            ),
          ),
          bottomNavigationBar: _MobileTactileBottomBar(
            currentPath: currentPath,
            pendingApprovalCount: pendingApprovalCount,
            onNavigate: onNavigate,
          ),
        );
      },
    );
  }
}

class _TabletTopBar extends StatelessWidget {
  const _TabletTopBar({
    required this.outletName,
    required this.isSingleRow,
    required this.pendingOutboxCount,
    required this.pendingApprovalCount,
    required this.currentUser,
    required this.isPathActive,
    required this.onNavigate,
    required this.onLogout,
  });

  final String outletName;
  final bool isSingleRow;
  final int pendingOutboxCount;
  final int pendingApprovalCount;
  final PenggunaRow? currentUser;
  final bool Function(String path) isPathActive;
  final ValueChanged<String> onNavigate;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final navTabs = _buildNavTabs();

    return Container(
      decoration: const BoxDecoration(
        color: AppTokens.surface,
        border: Border(
          bottom: BorderSide(color: AppTokens.ink, width: 2.0),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: isSingleRow
          ? Row(
              children: <Widget>[
                _BrandHeaderBlock(outletName: outletName),
                const SizedBox(width: 18),
                Container(
                  width: 2,
                  height: 28,
                  color: AppTokens.ink.withValues(alpha: 0.14),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(children: navTabs),
                  ),
                ),
                const SizedBox(width: 12),
                _StatusAndUserCluster(
                  pendingOutboxCount: pendingOutboxCount,
                  currentUser: currentUser,
                  onLogout: onLogout,
                ),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _BrandHeaderBlock(outletName: outletName),
                    ),
                    const SizedBox(width: 12),
                    _StatusAndUserCluster(
                      pendingOutboxCount: pendingOutboxCount,
                      currentUser: currentUser,
                      onLogout: onLogout,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Divider(height: 1, color: AppTokens.borderSubtle),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: navTabs),
                ),
              ],
            ),
    );
  }

  List<Widget> _buildNavTabs() {
    return <Widget>[
      _TopNavTabPill(
        label: 'Dashboard',
        isActive: isPathActive('/dashboard'),
        onTap: () => onNavigate('/dashboard'),
      ),
      const SizedBox(width: 6),
      _TopNavTabPill(
        label: 'Kasir',
        isActive: isPathActive('/kasir'),
        onTap: () => onNavigate('/kasir'),
      ),
      const SizedBox(width: 6),
      _TopNavTabPill(
        label: 'Katalog',
        isActive: isPathActive('/obat'),
        onTap: () => onNavigate('/obat'),
      ),
      const SizedBox(width: 6),
      _TopNavTabPill(
        label: 'Stok & ED',
        isActive: isPathActive('/stok'),
        onTap: () => onNavigate('/stok'),
      ),
      const SizedBox(width: 6),
      _TopNavTabPill(
        label: 'Pembelian',
        isActive: isPathActive('/pembelian'),
        onTap: () => onNavigate('/pembelian'),
      ),
      const SizedBox(width: 6),
      _TopNavTabPill(
        label: 'Supplier / PBF',
        isActive: isPathActive('/supplier'),
        onTap: () => onNavigate('/supplier'),
      ),
      const SizedBox(width: 6),
      _TopNavTabPill(
        label: 'Kas & Shift',
        isActive: isPathActive('/kas'),
        onTap: () => onNavigate('/kas'),
      ),
      const SizedBox(width: 6),
      _TopNavTabPill(
        label: 'Persetujuan',
        badgeCount: pendingApprovalCount,
        isActive: isPathActive('/persetujuan'),
        onTap: () => onNavigate('/persetujuan'),
      ),
      const SizedBox(width: 6),
      _TopNavTabPill(
        label: 'Pengguna & PIN',
        isActive: isPathActive('/pengguna'),
        onTap: () => onNavigate('/pengguna'),
      ),
      const SizedBox(width: 6),
      _TopNavTabPill(
        label: 'Pengaturan',
        isActive: isPathActive('/pengaturan'),
        onTap: () => onNavigate('/pengaturan'),
      ),
    ];
  }
}

class _BrandHeaderBlock extends StatelessWidget {
  const _BrandHeaderBlock({
    required this.outletName,
  });

  final String outletName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppTokens.mint,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTokens.ink,
              width: AppTokens.tactileBorderWidth,
            ),
            boxShadow: AppTokens.tactileShadowSm,
          ),
          child: const Icon(
            Icons.medication_rounded,
            color: AppTokens.ink,
            size: 21,
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                outletName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (theme.textTheme.titleSmall ??
                        const TextStyle(fontSize: 14))
                    .copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppTokens.ink,
                      height: 1.15,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                'Outlet Utama · Mode Terang',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (theme.textTheme.labelSmall ??
                        const TextStyle(fontSize: 11))
                    .copyWith(
                      color: AppTokens.inkMuted,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TopNavTabPill extends StatelessWidget {
  const _TopNavTabPill({
    required this.label,
    required this.isActive,
    required this.onTap,
    this.badgeCount = 0,
  });

  final String label;
  final bool isActive;
  final int badgeCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isActive,
      label: badgeCount > 0 ? '$label ($badgeCount menunggu)' : label,
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? AppTokens.sky : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isActive
              ? Border.all(
                  color: AppTokens.ink,
                  width: AppTokens.tactileBorderWidth,
                )
              : Border.all(color: Colors.transparent, width: 1.8),
          boxShadow: isActive ? AppTokens.tactileShadowSm : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            hoverColor: isActive ? Colors.transparent : AppTokens.paper,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 40),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight:
                            isActive ? FontWeight.w800 : FontWeight.w700,
                        color: isActive ? AppTokens.ink : AppTokens.inkMuted,
                      ),
                    ),
                    if (badgeCount > 0) ...<Widget>[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1.5,
                        ),
                        decoration: BoxDecoration(
                          color: AppTokens.danger,
                          borderRadius: AppTokens.pillBorderRadius,
                          border: Border.all(color: AppTokens.ink, width: 1.2),
                        ),
                        child: Text(
                          '$badgeCount',
                          style: AppTokens.tabularStyle(
                            const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              height: 1.1,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusAndUserCluster extends StatelessWidget {
  const _StatusAndUserCluster({
    required this.pendingOutboxCount,
    required this.currentUser,
    required this.onLogout,
  });

  final int pendingOutboxCount;
  final PenggunaRow? currentUser;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final userName = currentUser?.nama ?? 'Petugas';
    final initials = AppShell._initialsOf(userName);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        // Pil Scanner BT Siap
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6.5),
          decoration: BoxDecoration(
            color: AppTokens.mintSoft,
            borderRadius: AppTokens.pillBorderRadius,
            border: Border.all(color: AppTokens.ink, width: 1.6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppTokens.teal,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                'Scanner BT Siap',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: AppTokens.teal,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),

        // Pil Sinkronisasi Lokal / Outbox
        _OutboxStatusPill(pendingCount: pendingOutboxCount),
        const SizedBox(width: 10),

        // Profil Petugas Aktif
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppTokens.peach,
            shape: BoxShape.circle,
            border: Border.all(color: AppTokens.ink, width: 1.6),
          ),
          alignment: Alignment.center,
          child: Text(
            initials,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: AppTokens.ink,
            ),
          ),
        ),
        const SizedBox(width: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 120),
          child: Text(
            userName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: AppTokens.ink,
            ),
          ),
        ),
        const SizedBox(width: 8),

        // Tombol Ganti Petugas
        Semantics(
          button: true,
          label: 'Ganti Petugas',
          child: Material(
            color: AppTokens.paper,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: const BorderSide(color: AppTokens.ink, width: 1.5),
            ),
            child: InkWell(
              onTap: onLogout,
              borderRadius: BorderRadius.circular(10),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 40),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.swap_horiz_rounded,
                      size: 16,
                      color: AppTokens.ink,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Ganti Petugas',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OutboxStatusPill extends StatelessWidget {
  const _OutboxStatusPill({
    required this.pendingCount,
    this.compact = false,
  });

  final int pendingCount;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final hasQueue = pendingCount > 0;
    final bgColor = hasQueue ? AppTokens.butterSoft : AppTokens.mintSoft;
    final textColor = hasQueue ? AppTokens.amber : AppTokens.teal;
    final label = hasQueue
        ? (compact
              ? '$pendingCount antrean'
              : 'Offline · $pendingCount antrean')
        : (compact ? 'Lokal Aman' : 'Data Lokal Aman');

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 9 : 11,
        vertical: compact ? 5 : 6.5,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: AppTokens.pillBorderRadius,
        border: Border.all(color: AppTokens.ink, width: 1.5),
      ),
      child: Text(
        label,
        style: AppTokens.tabularStyle(
          TextStyle(
            fontSize: compact ? 11.0 : 11.5,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
      ),
    );
  }
}

class _MobileCompactTopBar extends StatelessWidget {
  const _MobileCompactTopBar({
    required this.outletName,
    required this.pendingOutboxCount,
    required this.currentUser,
    required this.onLogout,
  });

  final String outletName;
  final int pendingOutboxCount;
  final PenggunaRow? currentUser;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final userName = currentUser?.nama ?? 'Petugas';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: const BoxDecoration(
        color: AppTokens.surface,
        border: Border(
          bottom: BorderSide(color: AppTokens.ink, width: 2.0),
        ),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppTokens.mint,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTokens.ink, width: 1.6),
              boxShadow: AppTokens.tactileShadowSm,
            ),
            child: const Icon(
              Icons.medication_rounded,
              color: AppTokens.ink,
              size: 19,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  outletName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                    height: 1.15,
                  ),
                ),
                Text(
                  'Petugas: $userName',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppTokens.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          _OutboxStatusPill(
            pendingCount: pendingOutboxCount,
            compact: true,
          ),
          const SizedBox(width: 6),
          IconButton(
            onPressed: onLogout,
            tooltip: 'Ganti Petugas',
            style: IconButton.styleFrom(
              backgroundColor: AppTokens.peachSoft,
              side: const BorderSide(color: AppTokens.ink, width: 1.5),
            ),
            icon: const Icon(
              Icons.swap_horiz_rounded,
              size: 20,
              color: AppTokens.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileTactileBottomBar extends StatelessWidget {
  const _MobileTactileBottomBar({
    required this.currentPath,
    required this.pendingApprovalCount,
    required this.onNavigate,
  });

  final String currentPath;
  final int pendingApprovalCount;
  final ValueChanged<String> onNavigate;

  int get _selectedIndex {
    if (currentPath.startsWith('/dashboard')) return 0;
    if (currentPath.startsWith('/kasir')) return 1;
    if (currentPath.startsWith('/obat') || currentPath == '/') return 2;
    if (currentPath.startsWith('/persetujuan')) return 3;
    return 4;
  }

  void _openMoreSheet(BuildContext context) {
    final items = <({String label, String subtitle, IconData icon, String path})>[
      (
        label: 'Stok, Kedaluwarsa & Opname',
        subtitle: 'Kartu stok per batch, peringatan ED, stok opname',
        icon: Icons.inventory_2_outlined,
        path: '/stok',
      ),
      (
        label: 'Pembelian PBF & Hutang',
        subtitle: 'Saran belanja, PO WhatsApp, penerimaan faktur, hutang',
        icon: Icons.shopping_bag_outlined,
        path: '/pembelian',
      ),
      (
        label: 'Kas Shift & Prive',
        subtitle: 'Buka/tutup shift laci, pengeluaran, prive pemilik',
        icon: Icons.account_balance_wallet_outlined,
        path: '/kas',
      ),
      (
        label: 'Master Supplier / PBF',
        subtitle: 'Kontak WhatsApp sales & termin jatuh tempo',
        icon: Icons.local_shipping_outlined,
        path: '/supplier',
      ),
      (
        label: 'Pengguna & PIN Petugas',
        subtitle: 'Tambah pegawai, ganti PIN, aktif/nonaktif',
        icon: Icons.badge_outlined,
        path: '/pengguna',
      ),
      (
        label: 'Pengaturan Parameter Apotek',
        subtitle: 'Modal laci, batas diskon, margin golongan, ED',
        icon: Icons.tune_rounded,
        path: '/pengaturan',
      ),
    ];

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTokens.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        side: BorderSide(color: AppTokens.ink, width: 2),
      ),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Menu Modul Apotek',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppTokens.ink,
                ),
              ),
              const SizedBox(height: 10),
              for (final item in items)
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  tileColor: currentPath.startsWith(item.path)
                      ? AppTokens.skySoft
                      : null,
                  leading: Icon(item.icon, color: AppTokens.ink),
                  title: Text(
                    item.label,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: AppTokens.ink,
                    ),
                  ),
                  subtitle: Text(
                    item.subtitle,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppTokens.inkMuted,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    onNavigate(item.path);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeIdx = _selectedIndex;

    return Container(
      decoration: const BoxDecoration(
        color: AppTokens.surface,
        border: Border(
          top: BorderSide(color: AppTokens.ink, width: 2.0),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          child: Row(
            children: <Widget>[
              Expanded(
                child: _MobileNavItem(
                  label: 'Dashboard',
                  icon: Icons.space_dashboard_outlined,
                  activeIcon: Icons.space_dashboard_rounded,
                  isActive: activeIdx == 0,
                  onTap: () => onNavigate('/dashboard'),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: _MobileNavItem(
                  label: 'Kasir',
                  icon: Icons.point_of_sale_outlined,
                  activeIcon: Icons.point_of_sale_rounded,
                  isActive: activeIdx == 1,
                  onTap: () => onNavigate('/kasir'),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: _MobileNavItem(
                  label: 'Katalog',
                  icon: Icons.medication_outlined,
                  activeIcon: Icons.medication_rounded,
                  isActive: activeIdx == 2,
                  onTap: () => onNavigate('/obat'),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: _MobileNavItem(
                  label: 'Izin',
                  icon: Icons.verified_user_outlined,
                  activeIcon: Icons.verified_user_rounded,
                  badgeCount: pendingApprovalCount,
                  isActive: activeIdx == 3,
                  onTap: () => onNavigate('/persetujuan'),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: _MobileNavItem(
                  label: 'Menu',
                  icon: Icons.grid_view_outlined,
                  activeIcon: Icons.grid_view_rounded,
                  isActive: activeIdx == 4,
                  activeFill: AppTokens.butter,
                  onTap: () => _openMoreSheet(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileNavItem extends StatelessWidget {
  const _MobileNavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
    this.badgeCount = 0,
    this.activeFill = AppTokens.sky,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final int badgeCount;
  final Color activeFill;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isActive,
      label: badgeCount > 0 ? '$label ($badgeCount menunggu)' : label,
      child: Material(
        color: isActive ? activeFill : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isActive ? AppTokens.ink : Colors.transparent,
            width: 1.6,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 54),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      Icon(
                        isActive ? activeIcon : icon,
                        size: 21,
                        color: isActive ? AppTokens.ink : AppTokens.inkMuted,
                      ),
                      if (badgeCount > 0)
                        Positioned(
                          right: -10,
                          top: -5,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4.5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppTokens.danger,
                              borderRadius: AppTokens.pillBorderRadius,
                              border: Border.all(
                                color: AppTokens.ink,
                                width: 1.0,
                              ),
                            ),
                            child: Text(
                              '$badgeCount',
                              style: AppTokens.tabularStyle(
                                const TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
                      color: isActive ? AppTokens.ink : AppTokens.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Layar informasi jadwal pembangunan modul mingguan secara jujur sesuai
/// `docs/rencana_pembangunan.md` (Anti-Slop R-24 & R-38: tidak berpura-pura
/// menyajikan data stok/kasir fiktif sebelum modulnya dibangun).
class RoadmapPlaceholderScreen extends StatefulWidget {
  const RoadmapPlaceholderScreen({
    required this.minggu,
    super.key,
    this.onBackToKatalog,
  });

  final int minggu;
  final VoidCallback? onBackToKatalog;

  @override
  State<RoadmapPlaceholderScreen> createState() =>
      _RoadmapPlaceholderScreenState();
}

class _RoadmapPlaceholderScreenState extends State<RoadmapPlaceholderScreen> {
  late int _selectedMinggu;

  @override
  void initState() {
    super.initState();
    _selectedMinggu = widget.minggu.clamp(2, 6);
  }

  @override
  void didUpdateWidget(covariant RoadmapPlaceholderScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.minggu != widget.minggu) {
      _selectedMinggu = widget.minggu.clamp(2, 6);
    }
  }

  void _handleBack(BuildContext context) {
    if (widget.onBackToKatalog != null) {
      widget.onBackToKatalog!();
      return;
    }
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      router.go('/obat');
    } else {
      Navigator.maybeOf(context)?.maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spec = _RoadmapWeekSpec.of(_selectedMinggu);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Pemilih Minggu Pembangunan (Minggu 2 s.d. Minggu 6)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  for (var m = 2; m <= 6; m++)
                    _WeekChoicePill(
                      minggu: m,
                      isSelected: _selectedMinggu == m,
                      onTap: () {
                        setState(() {
                          _selectedMinggu = m;
                        });
                      },
                    ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceMd),

              TactileCard(
                backgroundColor: AppTokens.surface,
                padding: const EdgeInsets.all(AppTokens.spaceXl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: spec.badgeColor,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppTokens.ink,
                              width: AppTokens.tactileBorderWidth,
                            ),
                            boxShadow: AppTokens.tactileShadowSm,
                          ),
                          child: Icon(
                            spec.icon,
                            color: AppTokens.ink,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 3.5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTokens.butterSoft,
                                  borderRadius: AppTokens.pillBorderRadius,
                                  border: Border.all(
                                    color: AppTokens.ink,
                                    width: 1.4,
                                  ),
                                ),
                                child: Text(
                                  'JADWAL PEMBANGUNAN · MINGGU $_selectedMinggu',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: AppTokens.amber,
                                    letterSpacing: 0.25,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                spec.title,
                                style: (theme.textTheme.headlineSmall ??
                                        const TextStyle(fontSize: 20))
                                    .copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: AppTokens.ink,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
                    Text(
                      spec.summary,
                      style: (theme.textTheme.bodyLarge ??
                              const TextStyle(fontSize: 15))
                          .copyWith(
                            color: AppTokens.inkMuted,
                          ),
                    ),
                    const SizedBox(height: AppTokens.spaceLg),

                    Container(
                      padding: const EdgeInsets.all(AppTokens.spaceMd),
                      decoration: BoxDecoration(
                        color: AppTokens.paper,
                        borderRadius: AppTokens.controlBorderRadius,
                        border: Border.all(color: AppTokens.ink, width: 1.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Cakupan Fitur yang Hadir di Minggu $_selectedMinggu:',
                            style: (theme.textTheme.titleSmall ??
                                    const TextStyle(fontSize: 14))
                                .copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppTokens.ink,
                                ),
                          ),
                          const SizedBox(height: 10),
                          for (final point in spec.deliverables) ...<Widget>[
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  const Padding(
                                    padding: EdgeInsets.only(top: 2),
                                    child: Icon(
                                      Icons.check_circle_outline_rounded,
                                      size: 17,
                                      color: AppTokens.teal,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      point,
                                      style: (theme.textTheme.bodyMedium ??
                                              const TextStyle(fontSize: 14))
                                          .copyWith(color: AppTokens.ink),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    const SizedBox(height: AppTokens.spaceMd),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTokens.mintSoft,
                        borderRadius: AppTokens.controlBorderRadius,
                        border: Border.all(color: AppTokens.ink, width: 1.4),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Icon(
                            Icons.info_outline_rounded,
                            size: 19,
                            color: AppTokens.teal,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Minggu 1 berfokus merapikan fondasi data obat, barcode, supplier PBF, dan PIN petugas agar perhitungan stok batch serta kasir di tahap berikutnya akurat 100%.',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: AppTokens.ink,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppTokens.spaceLg),
                    DecoratedBox(
                      decoration: const BoxDecoration(
                        borderRadius: AppTokens.controlBorderRadius,
                        boxShadow: AppTokens.tactileShadowSm,
                      ),
                      child: FilledButton.icon(
                        onPressed: () => _handleBack(context),
                        icon: const Icon(Icons.arrow_back_rounded, size: 19),
                        label: const Text('Kembali ke Katalog Obat'),
                      ),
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
}

class _WeekChoicePill extends StatelessWidget {
  const _WeekChoicePill({
    required this.minggu,
    required this.isSelected,
    required this.onTap,
  });

  final int minggu;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: 'Lihat rencana Minggu $minggu',
      child: Material(
        color: isSelected ? AppTokens.sky : AppTokens.surface,
        shape: StadiumBorder(
          side: BorderSide(
            color: AppTokens.ink,
            width: isSelected ? 1.8 : 1.4,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Text(
              'Minggu $minggu',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w700,
                color: AppTokens.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoadmapWeekSpec {
  const _RoadmapWeekSpec({
    required this.title,
    required this.summary,
    required this.deliverables,
    required this.icon,
    required this.badgeColor,
  });

  final String title;
  final String summary;
  final List<String> deliverables;
  final IconData icon;
  final Color badgeColor;

  static _RoadmapWeekSpec of(int minggu) {
    switch (minggu) {
      case 2:
        return const _RoadmapWeekSpec(
          title: 'Stok per Batch, Kedaluwarsa, & Kartu Stok',
          summary:
              'Modul pengelolaan saldo stok per batch dan tanggal kedaluwarsa (ED) di atas tabel mutasi stok append-only.',
          deliverables: <String>[
            'Daftar stok per nomor batch dan konversi tampilan box ke satuan dasar (strip).',
            'Indikator peringatan kedaluwarsa otomatis: kuning (<= 6 bulan) dan merah (<= 3 bulan).',
            'Riwayat Kartu Stok lengkap yang tidak dapat dihapus atau dimanipulasi.',
          ],
          icon: Icons.inventory_2_rounded,
          badgeColor: AppTokens.sky,
        );
      case 3:
        return const _RoadmapWeekSpec(
          title: 'Pembelian PBF, Saran Belanja, & Hutang',
          summary:
              'Alur pemesanan barang ke Pedagang Besar Farmasi (PBF) hingga pencatatan faktur datang dan jatuh tempo.',
          deliverables: <String>[
            'Saran belanja otomatis ketika saldo stok obat menyentuh batas stok minimum.',
            'Pembuatan Surat Pesanan (PO) dengan persetujuan Pemilik dan kirim pesan langsung ke WhatsApp PBF.',
            'Pencatatan penerimaan faktur barang beserta pelacakan hutang bertempo.',
          ],
          icon: Icons.shopping_bag_rounded,
          badgeColor: AppTokens.peach,
        );
      case 4:
        return const _RoadmapWeekSpec(
          title: 'Kasir Cepat FEFO, Resep, & Struk Bluetooth',
          summary:
              'Layar transaksi penjualan kasir harian yang tetap berjalan penuh meskipun koneksi internet apotek mati.',
          deliverables: <String>[
            'Pemilihan batch otomatis berbasis FEFO (First Expired, First Out) dan blokir obat yang sudah kedaluwarsa.',
            'Pencatatan data pasien & dokter untuk penjualan Obat Keras (Wajib Resep).',
            'Pembayaran Tunai / QRIS dan cetak struk ke printer thermal Bluetooth 58 mm.',
          ],
          icon: Icons.point_of_sale_rounded,
          badgeColor: AppTokens.mint,
        );
      case 5:
        return const _RoadmapWeekSpec(
          title: 'Kas Shift, Pengeluaran, & Persetujuan HP Pemilik',
          summary:
              'Kontrol uang fisik laci kasir per pergantian jaga serta persetujuan jarak jauh dari HP Pemilik.',
          deliverables: <String>[
            'Buka dan tutup shift kasir dengan pencocokan kas fisik laci (wajib keterangan bila selisih melewati Rp5.000).',
            'Pencatatan pengeluaran operasional apotek dan pengambilan prive Pemilik.',
            'Notifikasi dan persetujuan batal transaksi atau diskon di atas 5% dari HP Pemilik.',
          ],
          icon: Icons.account_balance_wallet_rounded,
          badgeColor: AppTokens.butter,
        );
      default:
        return const _RoadmapWeekSpec(
          title: 'Dashboard Pemilik, Stok Opname, & Go-Live',
          summary:
              'Penyempurnaan akhir untuk pemantauan harian Pemilik dan penyesuaian stok fisik rak apotek.',
          deliverables: <String>[
            'Dashboard ringkasan penjualan, stok kritis, hutang jatuh tempo, dan kas bagi Pemilik.',
            'Stok opname penuh maupun parsial per rak dengan persetujuan hasil selisih oleh Pemilik.',
            'Pengujian ketahanan mode offline penuh sebelum dipakai berdampingan di apotek.',
          ],
          icon: Icons.analytics_rounded,
          badgeColor: AppTokens.lavender,
        );
    }
  }
}
