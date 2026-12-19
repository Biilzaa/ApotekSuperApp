import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/theme/app_tokens.dart';

/// Lembar / dialog pemindai barcode kamera modern Apotek SuperApp.
///
/// Menggabungkan:
/// 1. Pemindaian kamera langsung (`MobileScanner`) dengan bingkai bidik sudut
///    mint modern, kontrol lampu senter (torch), ganti kamera depan/belakang,
///    dan pengunci sekali-tembak agar tidak pernah memicu hasil ganda.
/// 2. Kolom input manual *"Atau ketik / tempel kode barcode manual"* beserta
///    tombol **Gunakan Kode** di bagian bawah sehingga alur scan selalu dapat
///    dipakai dan diuji di Emulator Android, tablet tanpa kamera belakang,
///    maupun ketika label barcode kemasan obat terkelupas/rusak.
class BarcodeScannerSheet extends StatefulWidget {
  const BarcodeScannerSheet({
    super.key,
    this.title = 'Pindai Barcode Obat',
    this.subtitle =
        'Arahkan barcode kemasan ke dalam bingkai, atau masukkan kode manual.',
    this.initialManualCode,
    this.onBarcodeDetected,
    this.popOnDetect = true,
    this.controller,
    this.enableCameraPreview,
  });

  final String title;
  final String subtitle;
  final String? initialManualCode;

  /// Callback opsional ketika barcode berhasil dipindai atau dikirim manual.
  final ValueChanged<String>? onBarcodeDetected;

  /// Bila `true` (bawaan untuk dialog/bottom sheet), menutup route aktif sambil
  /// mengembalikan kode barcode sebagai hasil `Navigator.pop(context, code)`.
  final bool popOnDetect;

  /// Controller eksternal opsional. Bila `null`, dibuatkan secara otomatis.
  final MobileScannerController? controller;

  /// Mengizinkan penonaktifan preview kamera native (otomatis `false` saat
  /// berjalan di dalam `flutter test` agar bebas dari error plugin kamera).
  final bool? enableCameraPreview;

  /// Menampilkan pemindai secara adaptif:
  /// - Di Tablet (`>= 720px`): Dialog terpusat proporsional (`maxWidth: 520`).
  /// - Di HP (`< 720px`): Modal Bottom Sheet yang menghormati tinggi keyboard.
  static Future<String?> show(
    BuildContext context, {
    String title = 'Pindai Barcode Obat',
    String subtitle =
        'Arahkan barcode kemasan ke dalam bingkai, atau masukkan kode manual.',
    String? initialManualCode,
    bool? enableCameraPreview,
  }) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if (screenWidth >= AppTokens.tabletBreakpoint) {
      return showDialog<String>(
        context: context,
        builder: (dialogContext) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: BarcodeScannerSheet(
                title: title,
                subtitle: subtitle,
                initialManualCode: initialManualCode,
                enableCameraPreview: enableCameraPreview,
              ),
            ),
          );
        },
      );
    }

    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      clipBehavior: Clip.antiAlias,
      builder: (sheetContext) {
        return BarcodeScannerSheet(
          title: title,
          subtitle: subtitle,
          initialManualCode: initialManualCode,
          enableCameraPreview: enableCameraPreview,
        );
      },
    );
  }

  @override
  State<BarcodeScannerSheet> createState() => _BarcodeScannerSheetState();
}

class _BarcodeScannerSheetState extends State<BarcodeScannerSheet> {
  MobileScannerController? _ownedController;
  late final TextEditingController _manualCodeController;
  final FocusNode _manualFocusNode = FocusNode();

  bool _hasCompleted = false;
  String? _manualValidationError;

  bool get _cameraEnabled =>
      widget.enableCameraPreview ?? !AppTheme.isFlutterTestEnvironment;

  MobileScannerController? get _scannerController =>
      widget.controller ?? _ownedController;

  @override
  void initState() {
    super.initState();
    _manualCodeController = TextEditingController(
      text: widget.initialManualCode ?? '',
    );

    if (_cameraEnabled && widget.controller == null) {
      _ownedController = MobileScannerController(
        detectionSpeed: DetectionSpeed.normal,
        facing: CameraFacing.back,
      );
    }
  }

  @override
  void dispose() {
    _manualCodeController.dispose();
    _manualFocusNode.dispose();
    final owned = _ownedController;
    if (owned != null) {
      unawaited(owned.dispose());
    }
    super.dispose();
  }

  void _handleBarcodeCapture(BarcodeCapture capture) {
    if (_hasCompleted) return;

    for (final item in capture.barcodes) {
      final candidate = (item.rawValue ?? item.displayValue ?? '').trim();
      if (candidate.isNotEmpty) {
        _completeWithCode(candidate);
        return;
      }
    }
  }

  void _submitManualCode() {
    final cleaned = _manualCodeController.text.trim();
    if (cleaned.isEmpty) {
      setState(() {
        _manualValidationError = 'Masukkan kode barcode terlebih dahulu.';
      });
      _manualFocusNode.requestFocus();
      return;
    }

    setState(() {
      _manualValidationError = null;
    });
    _completeWithCode(cleaned);
  }

  void _completeWithCode(String code) {
    if (_hasCompleted) return;
    _hasCompleted = true;

    unawaited(HapticFeedback.mediumImpact());
    final controller = _scannerController;
    if (controller != null &&
        controller.value.isInitialized &&
        controller.value.isRunning) {
      unawaited(controller.stop().catchError((Object _) {}));
    }

    widget.onBarcodeDetected?.call(code);
    if (widget.popOnDetect && mounted) {
      Navigator.of(context).pop(code);
    }
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final pasted = data?.text?.trim() ?? '';
    if (!mounted || pasted.isEmpty) return;

    setState(() {
      _manualCodeController.text = pasted;
      _manualCodeController.selection = TextSelection.collapsed(
        offset: pasted.length,
      );
      _manualValidationError = null;
    });
  }

  Future<void> _toggleTorch(MobileScannerController controller) async {
    if (!controller.value.isInitialized || !controller.value.isRunning) return;
    try {
      await controller.toggleTorch();
    } on Object {
      // Abaikan dengan aman pada perangkat/emulator tanpa lampu senter fisik.
    }
  }

  Future<void> _switchCamera(MobileScannerController controller) async {
    if (!controller.value.isInitialized || !controller.value.isRunning) return;
    try {
      await controller.switchCamera();
    } on Object {
      // Abaikan dengan aman bila perangkat hanya memiliki satu kamera.
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final previewHeight = (screenHeight * 0.30).clamp(190.0, 260.0);

    return ColoredBox(
      color: AppTokens.surface,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppTokens.spaceLg,
          AppTokens.spaceMd,
          AppTokens.spaceLg,
          AppTokens.spaceLg + bottomInset,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Pegangan atas sheet + baris judul & tombol tutup
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: const BoxDecoration(
                  color: AppTokens.borderStrong,
                  borderRadius: AppTokens.pillBorderRadius,
                ),
              ),
            ),
            const SizedBox(height: AppTokens.spaceSm),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppTokens.primarySoft,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTokens.primaryBorder),
                  ),
                  child: const Icon(
                    Icons.qr_code_scanner_rounded,
                    color: AppTokens.primaryPressed,
                    size: 22,
                  ),
                ),
                const SizedBox(width: AppTokens.spaceSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        widget.title,
                        style: (theme.textTheme.titleLarge ??
                                const TextStyle(fontSize: 18))
                            .copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppTokens.textPrimary,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.subtitle,
                        style: (theme.textTheme.bodySmall ??
                                const TextStyle(fontSize: 12.5))
                            .copyWith(
                              color: AppTokens.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  tooltip: 'Tutup pemindai',
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),

            const SizedBox(height: AppTokens.spaceMd),

            // Area Jendela Bidik Kamera
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: previewHeight,
                child: _buildCameraViewport(context),
              ),
            ),

            const SizedBox(height: AppTokens.spaceMd),

            // Area Input Manual (penting untuk Emulator, Tablet tanpa kamera, & barcode rusak)
            Container(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              decoration: BoxDecoration(
                color: AppTokens.canvas,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTokens.borderSubtle),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.keyboard_alt_outlined,
                        size: 18,
                        color: AppTokens.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Atau ketik / tempel kode barcode manual',
                          style: (theme.textTheme.labelLarge ??
                                  const TextStyle(fontSize: 13))
                              .copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppTokens.textPrimary,
                              ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final stackVertically = constraints.maxWidth < 380;
                      final codeField = ValueListenableBuilder<TextEditingValue>(
                        valueListenable: _manualCodeController,
                        builder: (context, value, _) {
                          return TextField(
                            controller: _manualCodeController,
                            focusNode: _manualFocusNode,
                            textInputAction: TextInputAction.done,
                            onChanged: (_) {
                              if (_manualValidationError != null) {
                                setState(() {
                                  _manualValidationError = null;
                                });
                              }
                            },
                            onSubmitted: (_) => _submitManualCode(),
                            style: AppTokens.tabularStyle(
                              (theme.textTheme.bodyLarge ??
                                      const TextStyle(fontSize: 15))
                                  .copyWith(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppTokens.textPrimary,
                                  ),
                            ),
                            decoration: InputDecoration(
                              hintText: 'Contoh: 8991234567890 atau APT-...',
                              errorText: _manualValidationError,
                              fillColor: AppTokens.surface,
                              suffixIcon: value.text.isNotEmpty
                                  ? IconButton(
                                      onPressed: () {
                                        _manualCodeController.clear();
                                        if (_manualValidationError != null) {
                                          setState(() {
                                            _manualValidationError = null;
                                          });
                                        }
                                      },
                                      tooltip: 'Hapus kode',
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        size: 18,
                                      ),
                                    )
                                  : IconButton(
                                      onPressed: _pasteFromClipboard,
                                      tooltip: 'Tempel kode dari papan klip',
                                      icon: const Icon(
                                        Icons.content_paste_rounded,
                                        size: 18,
                                      ),
                                    ),
                            ),
                          );
                        },
                      );

                      final submitButton = FilledButton.icon(
                        onPressed: _submitManualCode,
                        icon: const Icon(Icons.check_rounded, size: 19),
                        label: const Text('Gunakan Kode'),
                      );

                      if (stackVertically) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            codeField,
                            const SizedBox(height: 10),
                            submitButton,
                          ],
                        );
                      }

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(child: codeField),
                          const SizedBox(width: 10),
                          submitButton,
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraViewport(BuildContext context) {
    final controller = _scannerController;
    if (!_cameraEnabled || controller == null) {
      return _buildCameraUnavailablePlaceholder(
        context,
        message:
            'Pratinjau kamera tidak aktif pada perangkat uji ini. Silakan gunakan kolom input barcode manual di bawah.',
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        MobileScanner(
          controller: controller,
          onDetect: _handleBarcodeCapture,
          placeholderBuilder: (context) => _buildCameraLoadingPlaceholder(),
          errorBuilder: (context, exception) {
            return _buildCameraUnavailablePlaceholder(
              context,
              message: _friendlyCameraErrorMessage(exception),
            );
          },
        ),

        // Bingkai bidik sudut teal modern
        IgnorePointer(
          child: CustomPaint(
            painter: const _ScannerCornerFramePainter(
              cornerColor: AppTokens.accentMint,
              scrimColor: Color(0x470B2E2B),
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppTokens.surfaceDark.withValues(alpha: 0.82),
                    borderRadius: AppTokens.pillBorderRadius,
                  ),
                  child: const Text(
                    'Posisikan garis barcode di tengah bingkai',
                    style: TextStyle(
                      color: AppTokens.textOnDark,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        // Kontrol kamera (Lampu Senter & Ganti Kamera)
        Positioned(
          top: 10,
          right: 10,
          child: ValueListenableBuilder<MobileScannerState>(
            valueListenable: controller,
            builder: (context, state, _) {
              final canControl = state.isInitialized && state.isRunning;
              final torchAvailable =
                  canControl && state.torchState != TorchState.unavailable;
              final isTorchOn =
                  state.torchState == TorchState.on ||
                  state.torchState == TorchState.auto;
              final canSwitchCamera =
                  canControl &&
                  (state.availableCameras == null ||
                      state.availableCameras! >= 2);

              return Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _CameraOverlayButton(
                    icon: isTorchOn
                        ? Icons.flash_on_rounded
                        : Icons.flash_off_rounded,
                    tooltip: isTorchOn
                        ? 'Matikan lampu senter'
                        : 'Nyalakan lampu senter',
                    isActive: isTorchOn,
                    enabled: torchAvailable,
                    onTap: () => _toggleTorch(controller),
                  ),
                  const SizedBox(width: 8),
                  _CameraOverlayButton(
                    icon: Icons.cameraswitch_rounded,
                    tooltip: 'Ganti kamera',
                    enabled: canSwitchCamera,
                    onTap: () => _switchCamera(controller),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCameraLoadingPlaceholder() {
    return const ColoredBox(
      color: AppTokens.surfaceDark,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(
              width: 26,
              height: 26,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppTokens.accentMint,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Menyiapkan kamera pemindai...',
              style: TextStyle(
                color: AppTokens.textOnDark,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraUnavailablePlaceholder(
    BuildContext context, {
    required String message,
  }) {
    return ColoredBox(
      color: AppTokens.surfaceDark,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTokens.surfaceDarkElevated,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppTokens.accentMint.withValues(alpha: 0.45),
                  ),
                ),
                child: const Icon(
                  Icons.no_photography_outlined,
                  color: AppTokens.primarySoft,
                  size: 22,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTokens.textOnDark,
                  fontSize: 13,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _friendlyCameraErrorMessage(MobileScannerException exception) {
    switch (exception.errorCode) {
      case MobileScannerErrorCode.permissionDenied:
        return 'Izin kamera belum diaktifkan. Aktifkan izin kamera perangkat atau ketik kode barcode manual di bawah.';
      case MobileScannerErrorCode.unsupported:
        return 'Kamera tidak didukung pada perangkat atau emulator ini. Ketik kode barcode manual di bawah.';
      default:
        return 'Kamera belum dapat diakses saat ini. Anda tetap dapat mengetik atau menempel kode barcode di bawah.';
    }
  }
}

class _CameraOverlayButton extends StatelessWidget {
  const _CameraOverlayButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.enabled = true,
    this.isActive = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool enabled;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final bgColor = isActive
        ? AppTokens.accentMint
        : AppTokens.surfaceDark.withValues(alpha: 0.78);
    final fgColor = !enabled
        ? AppTokens.textOnDarkMuted.withValues(alpha: 0.45)
        : (isActive ? AppTokens.surfaceDark : AppTokens.textOnDark);

    return Material(
      color: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isActive
              ? Colors.white
              : Colors.white.withValues(alpha: 0.22),
        ),
      ),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(
              icon,
              size: 20,
              color: fgColor,
            ),
          ),
        ),
      ),
    );
  }
}

/// Menggambar area bidik tengah dengan penggelapan lembut di tepi luar dan
/// 4 siku sudut membulat berwarna [cornerColor].
class _ScannerCornerFramePainter extends CustomPainter {
  const _ScannerCornerFramePainter({
    required this.cornerColor,
    required this.scrimColor,
  });

  final Color cornerColor;
  final Color scrimColor;

  @override
  void paint(Canvas canvas, Size size) {
    final cutoutWidth = (size.width * 0.74).clamp(180.0, 320.0);
    final cutoutHeight = (size.height * 0.54).clamp(96.0, 150.0);
    final center = Offset(size.width / 2, (size.height / 2) - 8);
    final cutoutRect = Rect.fromCenter(
      center: center,
      width: cutoutWidth,
      height: cutoutHeight,
    );
    final cutoutRRect = RRect.fromRectAndRadius(
      cutoutRect,
      const Radius.circular(14),
    );

    // Lapisan teduh di luar jendela bidik
    final outerPath = Path()
      ..addRect(Offset.zero & size);
    final innerPath = Path()
      ..addRRect(cutoutRRect);
    final scrimPath = Path.combine(
      PathOperation.difference,
      outerPath,
      innerPath,
    );
    canvas.drawPath(
      scrimPath,
      Paint()..color = scrimColor,
    );

    // Garis panduan tipis di tengah untuk membantu meluruskan barcode 1D
    final guidePaint = Paint()
      ..color = cornerColor.withValues(alpha: 0.42)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(cutoutRect.left + 18, cutoutRect.center.dy),
      Offset(cutoutRect.right - 18, cutoutRect.center.dy),
      guidePaint,
    );

    // 4 Siku sudut teal modern
    final cornerPaint = Paint()
      ..color = cornerColor
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const arm = 22.0;
    const r = 14.0;
    final l = cutoutRect.left;
    final t = cutoutRect.top;
    final ri = cutoutRect.right;
    final b = cutoutRect.bottom;

    // Kiri-atas
    final topLeft = Path()
      ..moveTo(l, t + arm)
      ..lineTo(l, t + r)
      ..arcToPoint(
        Offset(l + r, t),
        radius: const Radius.circular(r),
      )
      ..lineTo(l + arm, t);

    // Kanan-atas
    final topRight = Path()
      ..moveTo(ri - arm, t)
      ..lineTo(ri - r, t)
      ..arcToPoint(
        Offset(ri, t + r),
        radius: const Radius.circular(r),
      )
      ..lineTo(ri, t + arm);

    // Kanan-bawah
    final bottomRight = Path()
      ..moveTo(ri, b - arm)
      ..lineTo(ri, b - r)
      ..arcToPoint(
        Offset(ri - r, b),
        radius: const Radius.circular(r),
      )
      ..lineTo(ri - arm, b);

    // Kiri-bawah
    final bottomLeft = Path()
      ..moveTo(l + arm, b)
      ..lineTo(l + r, b)
      ..arcToPoint(
        Offset(l, b - r),
        radius: const Radius.circular(r),
      )
      ..lineTo(l, b - arm);

    canvas
      ..drawPath(topLeft, cornerPaint)
      ..drawPath(topRight, cornerPaint)
      ..drawPath(bottomRight, cornerPaint)
      ..drawPath(bottomLeft, cornerPaint);
  }

  @override
  bool shouldRepaint(covariant _ScannerCornerFramePainter oldDelegate) {
    return oldDelegate.cornerColor != cornerColor ||
        oldDelegate.scrimColor != scrimColor;
  }
}
