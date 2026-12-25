import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/db/app_database.dart';
import '../../features/auth/presentation/kelola_pengguna_screen.dart';
import '../../features/auth/presentation/pin_login_screen.dart';
import '../../features/auth/providers/auth_providers.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/kas/presentation/kas_screen.dart';
import '../../features/kasir/presentation/kasir_screen.dart';
import '../../features/pembelian/presentation/pembelian_screen.dart';
import '../../features/pengaturan/presentation/pengaturan_screen.dart';
import '../../features/persetujuan/presentation/persetujuan_screen.dart';
import '../../features/produk/presentation/produk_list_screen.dart';
import '../../features/produk/presentation/supplier_list_screen.dart';
import '../../features/stok/presentation/stok_screen.dart';
import '../widgets/app_shell.dart';

class _AuthRouterRefreshNotifier extends ChangeNotifier {
  void notifyAuthChanged() {
    notifyListeners();
  }
}

/// Provider konfigurasi navigasi utama [GoRouter] Apotek SuperApp (Minggu 1-6 lengkap).
final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _AuthRouterRefreshNotifier();
  ref
    ..onDispose(refreshNotifier.dispose)
    ..listen<PenggunaRow?>(currentUserProvider, (_, _) {
      refreshNotifier.notifyAuthChanged();
    });

  final router = GoRouter(
    initialLocation: '/obat',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final currentUser = ref.read(currentUserProvider);
      final path = state.uri.path;
      final isAtLogin = path == '/login';

      if (currentUser == null) {
        return isAtLogin ? null : '/login';
      }

      if (isAtLogin || path == '/') {
        return '/obat';
      }

      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: '/login',
        builder: (context, state) => const PinLoginScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(
          currentPath: state.uri.path,
          onNavigate: (targetPath) => context.go(targetPath),
          child: child,
        ),
        routes: <RouteBase>[
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/kasir',
            builder: (context, state) => const KasirScreen(),
          ),
          GoRoute(
            path: '/obat',
            builder: (context, state) => const ProdukListScreen(),
          ),
          GoRoute(
            path: '/stok',
            builder: (context, state) => const StokScreen(),
          ),
          GoRoute(
            path: '/pembelian',
            builder: (context, state) => const PembelianScreen(),
          ),
          GoRoute(
            path: '/supplier',
            builder: (context, state) => const SupplierListScreen(),
          ),
          GoRoute(
            path: '/kas',
            builder: (context, state) => const KasScreen(),
          ),
          GoRoute(
            path: '/persetujuan',
            builder: (context, state) => const PersetujuanScreen(),
          ),
          GoRoute(
            path: '/pengguna',
            builder: (context, state) => const KelolaPenggunaScreen(),
          ),
          GoRoute(
            path: '/pengaturan',
            builder: (context, state) => const PengaturanScreen(),
          ),
          GoRoute(
            path: '/roadmap/:minggu',
            builder: (context, state) {
              final raw = state.pathParameters['minggu'] ?? '2';
              final minggu = int.tryParse(raw) ?? 2;
              return RoadmapPlaceholderScreen(
                minggu: minggu,
                onBackToKatalog: () => context.go('/obat'),
              );
            },
          ),
        ],
      ),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
});
