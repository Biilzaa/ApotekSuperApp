import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/tactile_pin_keypad.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../providers/auth_providers.dart';

/// Layar masuk PIN Petugas bergaya Bento Taktil Mode Terang (`DESIGN.md`).
///
/// - **Tablet (`>= 760px`)**: Bento 2 kolom proporsional di atas kanvas `#FDFDFB`.
///   Kolom kiri menampilkan identitas outlet hangat (`mintSoft` & `surface`),
///   sapaan *"Pilih Petugas Jaga Apotek"*, daftar kartu petugas aktif beravatar
///   pastel (`peach` untuk Pemilik, `mint` & `sky` untuk Pegawai), serta catatan
///   *"Offline-First · Seluruh aktivitas tercatat per petugas"*. Kolom kanan
///   menampilkan panel Bento [TactilePinKeypad].
/// - **HP (`< 760px`)**: Tersusun vertikal secara ergonomis di dalam
///   [SingleChildScrollView] tanpa risiko overflow.
class PinLoginScreen extends ConsumerStatefulWidget {
  const PinLoginScreen({
    super.key,
    this.onLoginSuccess,
  });

  final VoidCallback? onLoginSuccess;

  @override
  ConsumerState<PinLoginScreen> createState() => _PinLoginScreenState();
}

class _PinLoginScreenState extends ConsumerState<PinLoginScreen> {
  static const double _twoColumnBreakpoint = 760.0;

  final GlobalKey<TactilePinKeypadState> _keypadKey =
      GlobalKey<TactilePinKeypadState>();

  String? _selectedUserId;
  String? _errorMessage;
  bool _isSubmitting = false;

  void _selectUser(PenggunaRow user) {
    if (_selectedUserId == user.id) return;
    _keypadKey.currentState?.clearPin();
    setState(() {
      _selectedUserId = user.id;
      _errorMessage = null;
    });
  }

  PenggunaRow? _resolveSelectedUser(List<PenggunaRow> users) {
    if (users.isEmpty) return null;
    if (_selectedUserId != null) {
      for (final u in users) {
        if (u.id == _selectedUserId) return u;
      }
    }
    return users.first;
  }

  Future<void> _handlePinSubmit(PenggunaRow? selectedUser, String pin) async {
    if (selectedUser == null || _isSubmitting) return;

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final result = await ref
          .read(currentUserProvider.notifier)
          .login(selectedUser.id, pin);

      if (!mounted) return;

      if (result.isSuccess) {
        setState(() {
          _isSubmitting = false;
          _errorMessage = null;
        });
        widget.onLoginSuccess?.call();
      } else {
        _keypadKey.currentState?.clearPin();
        setState(() {
          _isSubmitting = false;
          _errorMessage =
              result.errorMessage ?? 'PIN salah atau akun tidak aktif';
        });
      }
    } on Object {
      if (!mounted) return;
      _keypadKey.currentState?.clearPin();
      setState(() {
        _isSubmitting = false;
        _errorMessage = 'Terjadi kendala saat membaca data lokal. Coba lagi.';
      });
    }
  }

  static Color _avatarFillFor(PenggunaRow user, int index) {
    if (user.peran == PeranPengguna.pemilik.kode) {
      return AppTokens.peach;
    }
    return index.isEven ? AppTokens.mint : AppTokens.sky;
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
  Widget build(BuildContext context) {
    final outletAsync = ref.watch(currentOutletProvider);
    final activeUsersAsync = ref.watch(activeUsersProvider);

    final outletName =
        outletAsync.valueOrNull?.nama ?? AppConstants.defaultOutletName;
    final outletAlamat = outletAsync.valueOrNull?.alamat;

    final users = activeUsersAsync.valueOrNull ?? const <PenggunaRow>[];
    final selectedUser = _resolveSelectedUser(users);

    return Scaffold(
      backgroundColor: AppTokens.paper,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTwoColumn = constraints.maxWidth >= _twoColumnBreakpoint;

            if (isTwoColumn) {
              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppTokens.spaceXl),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 980),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          flex: 11,
                          child: _buildStaffIdentityPanel(
                            context,
                            outletName: outletName,
                            outletAlamat: outletAlamat,
                            activeUsersAsync: activeUsersAsync,
                            selectedUser: selectedUser,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceLg),
                        Expanded(
                          flex: 10,
                          child: _buildKeypadPanel(
                            context,
                            selectedUser: selectedUser,
                            selectedIndex: selectedUser == null
                                ? 0
                                : users.indexOf(selectedUser),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            // Tata letak HP (< 760px): Vertikal di dalam SingleChildScrollView
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _buildStaffIdentityPanel(
                        context,
                        outletName: outletName,
                        outletAlamat: outletAlamat,
                        activeUsersAsync: activeUsersAsync,
                        selectedUser: selectedUser,
                      ),
                      const SizedBox(height: AppTokens.spaceMd),
                      _buildKeypadPanel(
                        context,
                        selectedUser: selectedUser,
                        selectedIndex: selectedUser == null
                            ? 0
                            : users.indexOf(selectedUser),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStaffIdentityPanel(
    BuildContext context, {
    required String outletName,
    required String? outletAlamat,
    required AsyncValue<List<PenggunaRow>> activeUsersAsync,
    required PenggunaRow? selectedUser,
  }) {
    final theme = Theme.of(context);

    return TactileCard(
      backgroundColor: AppTokens.surface,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Header Identitas Apotek Mode Terang (mintSoft)
          Container(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            decoration: const BoxDecoration(
              color: AppTokens.mintSoft,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppTokens.cardRadius - 2),
              ),
              border: Border(
                bottom: BorderSide(color: AppTokens.ink, width: 1.6),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      width: 44,
                      height: 44,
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
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            outletName,
                            style: (theme.textTheme.titleMedium ??
                                    const TextStyle(fontSize: 16))
                                .copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppTokens.ink,
                                ),
                          ),
                          if (outletAlamat != null &&
                              outletAlamat.trim().isNotEmpty)
                            Text(
                              outletAlamat,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: (theme.textTheme.bodySmall ??
                                      const TextStyle(fontSize: 12))
                                  .copyWith(color: AppTokens.inkMuted),
                            ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTokens.surface,
                        borderRadius: AppTokens.pillBorderRadius,
                        border: Border.all(color: AppTokens.ink, width: 1.4),
                      ),
                      child: const Text(
                        'Siap Offline',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppTokens.teal,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'Pilih Petugas Jaga Apotek',
                  style: (theme.textTheme.headlineSmall ??
                          const TextStyle(fontSize: 20))
                      .copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Ketuk nama Anda di bawah, lalu masukkan 4-6 digit PIN untuk membuka meja kerja apotek.',
                  style: (theme.textTheme.bodySmall ??
                          const TextStyle(fontSize: 12.5))
                      .copyWith(
                        color: AppTokens.inkMuted,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),

          // Daftar Kartu Petugas Aktif
          Padding(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: activeUsersAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 28),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SizedBox(
                        width: 26,
                        height: 26,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: AppTokens.primary,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Memuat daftar petugas aktif...',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppTokens.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              error: (err, _) => Container(
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                decoration: BoxDecoration(
                  color: AppTokens.roseSoft,
                  borderRadius: AppTokens.controlBorderRadius,
                  border: Border.all(color: AppTokens.danger, width: 1.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Gagal memuat daftar petugas dari penyimpanan lokal.',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.dangerText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: () => ref.invalidate(activeUsersProvider),
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: const Text('Muat Ulang'),
                    ),
                  ],
                ),
              ),
              data: (users) {
                if (users.isEmpty) {
                  return Container(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    decoration: BoxDecoration(
                      color: AppTokens.butterSoft,
                      borderRadius: AppTokens.controlBorderRadius,
                      border: Border.all(color: AppTokens.ink, width: 1.5),
                    ),
                    child: const Row(
                      children: <Widget>[
                        Icon(
                          Icons.person_off_outlined,
                          color: AppTokens.amber,
                          size: 22,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Belum ada akun petugas aktif yang terdaftar pada outlet ini.',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppTokens.ink,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    for (var i = 0; i < users.length; i++) ...<Widget>[
                      if (i > 0) const SizedBox(height: 10),
                      _StaffChoiceCard(
                        user: users[i],
                        avatarFill: _avatarFillFor(users[i], i),
                        initials: _initialsOf(users[i].nama),
                        isSelected: selectedUser?.id == users[i].id,
                        enabled: !_isSubmitting,
                        onTap: () => _selectUser(users[i]),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),

          // Catatan Bawah Offline-First & Audit
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.spaceLg,
              vertical: 13,
            ),
            decoration: const BoxDecoration(
              color: AppTokens.paper,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(AppTokens.cardRadius - 2),
              ),
              border: Border(
                top: BorderSide(color: AppTokens.borderSubtle, width: 1),
              ),
            ),
            child: const Row(
              children: <Widget>[
                Icon(
                  Icons.verified_user_outlined,
                  size: 17,
                  color: AppTokens.teal,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Offline-First · Seluruh aktivitas tercatat per petugas',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTokens.inkMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeypadPanel(
    BuildContext context, {
    required PenggunaRow? selectedUser,
    required int selectedIndex,
  }) {
    final isPemilik = selectedUser?.peran == PeranPengguna.pemilik.kode;
    final peranLabel = isPemilik ? 'Pemilik' : 'Pegawai';
    final avatarColor = selectedUser == null
        ? AppTokens.canvasSubtle
        : _avatarFillFor(selectedUser, selectedIndex < 0 ? 0 : selectedIndex);

    return TactileCard(
      backgroundColor: AppTokens.surface,
      padding: const EdgeInsets.all(AppTokens.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (selectedUser != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isPemilik ? AppTokens.peachSoft : AppTokens.skySoft,
                borderRadius: AppTokens.controlBorderRadius,
                border: Border.all(color: AppTokens.ink, width: 1.5),
              ),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: avatarColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTokens.ink, width: 1.6),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _initialsOf(selectedUser.nama),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          selectedUser.nama,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppTokens.ink,
                          ),
                        ),
                        Text(
                          'Masuk sebagai $peranLabel',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppTokens.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          if (selectedUser != null) const SizedBox(height: AppTokens.spaceMd),
          Center(
            child: TactilePinKeypad(
              key: _keypadKey,
              headerTitle: 'Masukkan PIN Petugas',
              headerSubtitle: selectedUser != null
                  ? 'Ketik 4-6 digit PIN milik ${selectedUser.nama}'
                  : 'Pilih kartu petugas terlebih dahulu',
              submitLabel: 'Masuk',
              submitIcon: Icons.login_rounded,
              errorText: _errorMessage,
              isBusy: _isSubmitting,
              enabled: selectedUser != null,
              onChanged: (_) {
                if (_errorMessage != null) {
                  setState(() {
                    _errorMessage = null;
                  });
                }
              },
              onSubmit: (pin) => _handlePinSubmit(selectedUser, pin),
            ),
          ),
        ],
      ),
    );
  }
}

class _StaffChoiceCard extends StatelessWidget {
  const _StaffChoiceCard({
    required this.user,
    required this.avatarFill,
    required this.initials,
    required this.isSelected,
    required this.enabled,
    required this.onTap,
  });

  final PenggunaRow user;
  final Color avatarFill;
  final String initials;
  final bool isSelected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isPemilik = user.peran == PeranPengguna.pemilik.kode;
    final roleLabel = isPemilik ? 'Pemilik' : 'Pegawai';

    return TactileCard(
      onTap: enabled ? onTap : null,
      isSelected: isSelected,
      compactShadow: true,
      showShadow: isSelected,
      borderRadius: 14,
      backgroundColor: AppTokens.paper,
      selectedBackgroundColor: AppTokens.skySoft,
      borderColor: AppTokens.ink,
      selectedBorderColor: AppTokens.ink,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      semanticLabel:
          '${user.nama}, peran $roleLabel${isSelected ? ", sedang dipilih" : ""}',
      child: Row(
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: avatarFill,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTokens.ink,
                width: AppTokens.tactileBorderWidth,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  user.nama,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2.5,
                  ),
                  decoration: BoxDecoration(
                    color: isPemilik ? AppTokens.peachSoft : AppTokens.mintSoft,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppTokens.ink, width: 1.2),
                  ),
                  child: Text(
                    roleLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: isPemilik ? AppTokens.terracotta : AppTokens.teal,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (isSelected)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4.5),
              decoration: const BoxDecoration(
                color: AppTokens.ink,
                borderRadius: AppTokens.pillBorderRadius,
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(Icons.check_rounded, size: 13, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Dipilih',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            )
          else
            const Icon(
              Icons.chevron_right_rounded,
              color: AppTokens.inkMuted,
              size: 20,
            ),
        ],
      ),
    );
  }
}
