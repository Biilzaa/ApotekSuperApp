import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Bilah komando pencarian & pemindai barcode Bento Taktil Mode Terang.
///
/// Menyediakan:
/// - Kolom pencarian taktil berbingkai `1.8px AppTokens.ink` + `tactileShadowSm`
///   dengan ikon cari dan tombol hapus cepat (`X`) saat terdapat teks.
/// - Indikator pil status *"Scanner Siap"* untuk menandakan kesiapan pembaca
///   barcode Bluetooth mode keyboard HID.
/// - Tombol taktil **Scan Kamera** (`Icons.qr_code_scanner_rounded`).
/// - Slot aksi utama di sisi kanan (misalnya tombol `+ Tambah Obat` berlatar `mint`).
/// - Tata letak responsif otomatis: satu baris sejajar di layar lebar
///   (`>= 720px`) dan dua baris ergonomis tanpa overflow di layar HP (`< 720px`).
class CommandSearchBar extends StatefulWidget {
  const CommandSearchBar({
    super.key,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.onScanCameraTap,
    this.primaryAction,
    this.hintText = 'Cari obat, rak, atau scan barcode...',
    this.showScannerReadyIndicator = true,
    this.scannerReadyLabel = 'Scanner Siap',
    this.scanCameraLabel = 'Scan Kamera',
    this.autofocus = false,
  });

  /// Controller teks pencarian. Bila `null`, widget membuat controller internal.
  final TextEditingController? controller;

  /// Node fokus opsional untuk integrasi fokus otomatis dari halaman induk.
  final FocusNode? focusNode;

  /// Callback setiap kali isi teks berubah.
  final ValueChanged<String>? onChanged;

  /// Callback saat tombol `Enter` / `Cari` ditekan.
  final ValueChanged<String>? onSubmitted;

  /// Callback tambahan saat tombol hapus cepat (`X`) diketuk.
  final VoidCallback? onClear;

  /// Callback untuk membuka pemindai barcode kamera. Bila `null`, tombol
  /// **Scan Kamera** tidak ditampilkan agar tidak ada kontrol mati.
  final VoidCallback? onScanCameraTap;

  /// Widget aksi utama di kanan (contoh: tombol `+ Tambah Obat`).
  final Widget? primaryAction;

  /// Teks petunjuk pada kolom pencarian.
  final String hintText;

  /// Menampilkan pil penanda kesiapan scanner Bluetooth HID.
  final bool showScannerReadyIndicator;

  /// Teks pada pil indikator kesiapan scanner Bluetooth HID.
  final String scannerReadyLabel;

  /// Label pada tombol sekunder pemindai kamera.
  final String scanCameraLabel;

  /// Fokus otomatis pada kolom pencarian saat layar dibuka.
  final bool autofocus;

  @override
  State<CommandSearchBar> createState() => _CommandSearchBarState();
}

class _CommandSearchBarState extends State<CommandSearchBar> {
  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;
  bool _isFocused = false;

  TextEditingController get _effectiveController =>
      widget.controller ?? (_internalController ??= TextEditingController());

  FocusNode get _effectiveFocusNode =>
      widget.focusNode ?? (_internalFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _effectiveFocusNode.addListener(_handleFocusChange);
    _isFocused = _effectiveFocusNode.hasFocus;
  }

  @override
  void didUpdateWidget(covariant CommandSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)?.removeListener(
        _handleFocusChange,
      );
      _effectiveFocusNode.addListener(_handleFocusChange);
      _isFocused = _effectiveFocusNode.hasFocus;
    }
  }

  void _handleFocusChange() {
    final hasFocus = _effectiveFocusNode.hasFocus;
    if (_isFocused != hasFocus && mounted) {
      setState(() {
        _isFocused = hasFocus;
      });
    }
  }

  void _clearSearch() {
    _effectiveController.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
    _effectiveFocusNode.requestFocus();
  }

  @override
  void dispose() {
    _effectiveFocusNode.removeListener(_handleFocusChange);
    _internalController?.dispose();
    _internalFocusNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTabletWide =
            constraints.maxWidth >= AppTokens.tabletBreakpoint;

        if (isTabletWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(
                child: _buildSearchField(
                  context,
                  embedScannerPillInside: widget.showScannerReadyIndicator,
                ),
              ),
              if (widget.onScanCameraTap != null) ...<Widget>[
                const SizedBox(width: AppTokens.spaceSm),
                _buildScanCameraButton(),
              ],
              if (widget.primaryAction != null) ...<Widget>[
                const SizedBox(width: AppTokens.spaceSm),
                DecoratedBox(
                  decoration: const BoxDecoration(
                    borderRadius: AppTokens.controlBorderRadius,
                    boxShadow: AppTokens.tactileShadowSm,
                  ),
                  child: widget.primaryAction!,
                ),
              ],
            ],
          );
        }

        // Tata letak 2 baris ergonomis untuk layar HP / tablet sempit (< 720px)
        final hasSecondRow =
            widget.showScannerReadyIndicator ||
            widget.onScanCameraTap != null ||
            widget.primaryAction != null;

        final isVeryNarrow = constraints.maxWidth < 460;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _buildSearchField(
              context,
              embedScannerPillInside: false,
            ),
            if (hasSecondRow) ...<Widget>[
              const SizedBox(height: 10),
              if (isVeryNarrow)
                _buildCompactMobileActionBlock()
              else
                Row(
                  children: <Widget>[
                    if (widget.showScannerReadyIndicator)
                      _ScannerReadyPill(label: widget.scannerReadyLabel),
                    const Spacer(),
                    if (widget.onScanCameraTap != null)
                      _buildScanCameraButton(),
                    if (widget.onScanCameraTap != null &&
                        widget.primaryAction != null)
                      const SizedBox(width: 10),
                    if (widget.primaryAction != null)
                      DecoratedBox(
                        decoration: const BoxDecoration(
                          borderRadius: AppTokens.controlBorderRadius,
                          boxShadow: AppTokens.tactileShadowSm,
                        ),
                        child: widget.primaryAction!,
                      ),
                  ],
                ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildCompactMobileActionBlock() {
    final hasButtons =
        widget.onScanCameraTap != null || widget.primaryAction != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (hasButtons)
          Row(
            children: <Widget>[
              if (widget.onScanCameraTap != null)
                Expanded(child: _buildScanCameraButton()),
              if (widget.onScanCameraTap != null &&
                  widget.primaryAction != null)
                const SizedBox(width: 8),
              if (widget.primaryAction != null)
                Expanded(
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      borderRadius: AppTokens.controlBorderRadius,
                      boxShadow: AppTokens.tactileShadowSm,
                    ),
                    child: widget.primaryAction!,
                  ),
                ),
            ],
          ),
        if (widget.showScannerReadyIndicator) ...<Widget>[
          if (hasButtons) const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: _ScannerReadyPill(label: widget.scannerReadyLabel),
          ),
        ],
      ],
    );
  }

  Widget _buildScanCameraButton() {
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: AppTokens.controlBorderRadius,
        boxShadow: AppTokens.tactileShadowSm,
      ),
      child: OutlinedButton.icon(
        onPressed: widget.onScanCameraTap,
        icon: const Icon(
          Icons.qr_code_scanner_rounded,
          size: 19,
          color: AppTokens.ink,
        ),
        label: Text(
          widget.scanCameraLabel,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildSearchField(
    BuildContext context, {
    required bool embedScannerPillInside,
  }) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: AppTokens.controlBorderRadius,
        boxShadow: AppTokens.tactileShadowSm,
      ),
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _effectiveController,
        builder: (context, value, _) {
          final hasText = value.text.isNotEmpty;

          return TextField(
            controller: _effectiveController,
            focusNode: _effectiveFocusNode,
            autofocus: widget.autofocus,
            textInputAction: TextInputAction.search,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
            style: (theme.textTheme.bodyLarge ?? const TextStyle(fontSize: 15))
                .copyWith(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.ink,
                ),
            decoration: InputDecoration(
              hintText: widget.hintText,
              enabledBorder: const OutlineInputBorder(
                borderRadius: AppTokens.controlBorderRadius,
                borderSide: BorderSide(
                  color: AppTokens.ink,
                  width: AppTokens.tactileBorderWidth,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: AppTokens.controlBorderRadius,
                borderSide: BorderSide(
                  color: AppTokens.primary,
                  width: 2.2,
                ),
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                size: 21,
                color: _isFocused ? AppTokens.primary : AppTokens.ink,
              ),
              suffixIconConstraints: const BoxConstraints(
                minHeight: AppTokens.minTouchTarget,
              ),
              suffixIcon: (hasText || embedScannerPillInside)
                  ? Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          if (hasText)
                            IconButton(
                              onPressed: _clearSearch,
                              tooltip: 'Bersihkan pencarian',
                              icon: Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: AppTokens.canvasSubtle,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppTokens.ink,
                                    width: 1.2,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.close_rounded,
                                  size: 14,
                                  color: AppTokens.ink,
                                ),
                              ),
                            ),
                          if (embedScannerPillInside) ...<Widget>[
                            if (hasText) const SizedBox(width: 4),
                            _ScannerReadyPill(label: widget.scannerReadyLabel),
                          ],
                        ],
                      ),
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }
}

/// Pil status tenang penanda kesiapan pembaca barcode Bluetooth HID.
///
/// Memakai titik status statis tanpa animasi berdenyut terus-menerus agar tidak
/// mengganggu fokus mata kasir selama shift panjang.
class _ScannerReadyPill extends StatelessWidget {
  const _ScannerReadyPill({
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      label: 'Status pembaca barcode Bluetooth: $label',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5.5),
        decoration: BoxDecoration(
          color: AppTokens.mintSoft,
          borderRadius: AppTokens.pillBorderRadius,
          border: Border.all(color: AppTokens.ink, width: 1.4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: AppTokens.teal,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: (theme.textTheme.labelSmall ??
                      const TextStyle(fontSize: 11.5))
                  .copyWith(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.teal,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
