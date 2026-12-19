import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_tokens.dart';

/// Papan tombol PIN Bento Taktil Mode Terang bergaya tombol fisik.
///
/// Mendukung:
/// - Panjang PIN fleksibel `4` sampai `6` digit ([minPinLength]..[maxPinLength]).
/// - Indikator bulatan PIN taktil tanpa membocorkan angka PIN.
/// - Tombol angka `0-9` berukuran besar (`>= 60px`), tombol `Hapus` (ketuk untuk
///   hapus 1 digit, tahan untuk kosongkan semua), tombol `Ulang`, serta tombol
///   konfirmasi utama (`Masuk` / `Konfirmasi`) berlatar `mint` & border `ink`.
/// - Masukan keyboard fisik maupun numpad eksternal pada tablet Android/Desktop
///   (`0-9`, `Backspace`, `Delete`/`Escape`, `Enter`).
/// - Umpan balik getar ringan (`HapticFeedback.lightImpact()`).
class TactilePinKeypad extends StatefulWidget {
  const TactilePinKeypad({
    required this.onSubmit,
    super.key,
    this.onChanged,
    this.minPinLength = 4,
    this.maxPinLength = 6,
    this.autoSubmitOnMaxLength = false,
    this.submitLabel = 'Masuk',
    this.submitIcon = Icons.arrow_forward_rounded,
    this.headerTitle,
    this.headerSubtitle,
    this.errorText,
    this.isBusy = false,
    this.enabled = true,
    this.autofocus = true,
    this.maxWidth = 360.0,
    this.buttonHeight = AppTokens.keypadButtonHeight,
  }) : assert(
         minPinLength >= 4 && minPinLength <= maxPinLength,
         'minPinLength wajib >= 4 dan <= maxPinLength',
       ),
       assert(
         maxPinLength <= 8,
         'maxPinLength maksimal 8 digit agar indikator tetap proporsional',
       ),
       assert(
         buttonHeight >= 60.0,
         'Tinggi tombol numpad wajib minimal 60px sesuai spesifikasi sentuh',
       );

  /// Dipanggil ketika pengguna menekan tombol submit (atau mencapai
  /// [maxPinLength] bila [autoSubmitOnMaxLength] bernilai `true`).
  final ValueChanged<String> onSubmit;

  /// Dipanggil setiap kali deretan digit PIN berubah.
  final ValueChanged<String>? onChanged;

  /// Panjang digit minimum agar PIN dapat disubmit (default `4`).
  final int minPinLength;

  /// Panjang digit maksimum PIN (default `6`).
  final int maxPinLength;

  /// Bila `true`, PIN otomatis disubmit begitu mencapai [maxPinLength] digit.
  final bool autoSubmitOnMaxLength;

  /// Label tombol konfirmasi utama (misal `'Masuk'` atau `'Otorisasi & Hapus'`).
  final String submitLabel;

  /// Ikon pada tombol konfirmasi utama.
  final IconData submitIcon;

  /// Judul opsional di atas indikator bulatan PIN.
  final String? headerTitle;

  /// Subjudul opsional di bawah [headerTitle].
  final String? headerSubtitle;

  /// Pesan kesalahan validasi PIN (misal `'PIN tidak cocok, silakan coba lagi'`).
  final String? errorText;

  /// Menampilkan indikator proses verifikasi dan mengunci input sementara.
  final bool isBusy;

  /// Mengaktifkan atau menonaktifkan seluruh papan tombol.
  final bool enabled;

  /// Meminta fokus keyboard otomatis saat widget tampil.
  final bool autofocus;

  /// Lebar maksimum area keypad agar proporsional di layar tablet lebar.
  final double maxWidth;

  /// Tinggi setiap tombol angka (`>= 60px`).
  final double buttonHeight;

  @override
  State<TactilePinKeypad> createState() => TactilePinKeypadState();
}

class TactilePinKeypadState extends State<TactilePinKeypad> {
  final FocusNode _keyboardFocusNode = FocusNode(
    debugLabel: 'TactilePinKeypadFocus',
  );
  String _pin = '';

  /// Nilai PIN saat ini.
  String get currentPin => _pin;

  bool get _canInteract => widget.enabled && !widget.isBusy;

  bool get _canSubmit => _canInteract && _pin.length >= widget.minPinLength;

  /// Mengosongkan seluruh digit PIN yang sudah diketik.
  void clearPin() {
    if (_pin.isEmpty) return;
    setState(() {
      _pin = '';
    });
    widget.onChanged?.call(_pin);
  }

  void _appendDigit(String digit) {
    if (!_canInteract) return;
    if (_pin.length >= widget.maxPinLength) return;

    if (!_keyboardFocusNode.hasFocus) {
      _keyboardFocusNode.requestFocus();
    }

    unawaited(HapticFeedback.lightImpact());
    final nextPin = '$_pin$digit';
    setState(() {
      _pin = nextPin;
    });
    widget.onChanged?.call(nextPin);

    if (widget.autoSubmitOnMaxLength && nextPin.length == widget.maxPinLength) {
      _submitPin();
    }
  }

  void _deleteLastDigit() {
    if (!_canInteract || _pin.isEmpty) return;
    unawaited(HapticFeedback.lightImpact());
    final nextPin = _pin.substring(0, _pin.length - 1);
    setState(() {
      _pin = nextPin;
    });
    widget.onChanged?.call(nextPin);
  }

  void _clearAllWithFeedback() {
    if (!_canInteract || _pin.isEmpty) return;
    unawaited(HapticFeedback.mediumImpact());
    clearPin();
  }

  void _submitPin() {
    if (!_canSubmit) return;
    unawaited(HapticFeedback.mediumImpact());
    widget.onSubmit(_pin);
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (!_canInteract) return KeyEventResult.ignored;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.backspace) {
      _deleteLastDigit();
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.delete || key == LogicalKeyboardKey.escape) {
      if (_pin.isNotEmpty) {
        _clearAllWithFeedback();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter) {
      if (_canSubmit) {
        _submitPin();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    final digit = _extractDigitFromKey(event);
    if (digit != null) {
      _appendDigit(digit);
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  String? _extractDigitFromKey(KeyEvent event) {
    final char = event.character;
    if (char != null && char.length == 1) {
      final unit = char.codeUnitAt(0);
      if (unit >= 0x30 && unit <= 0x39) {
        return char;
      }
    }

    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.digit0 || key == LogicalKeyboardKey.numpad0) {
      return '0';
    }
    if (key == LogicalKeyboardKey.digit1 || key == LogicalKeyboardKey.numpad1) {
      return '1';
    }
    if (key == LogicalKeyboardKey.digit2 || key == LogicalKeyboardKey.numpad2) {
      return '2';
    }
    if (key == LogicalKeyboardKey.digit3 || key == LogicalKeyboardKey.numpad3) {
      return '3';
    }
    if (key == LogicalKeyboardKey.digit4 || key == LogicalKeyboardKey.numpad4) {
      return '4';
    }
    if (key == LogicalKeyboardKey.digit5 || key == LogicalKeyboardKey.numpad5) {
      return '5';
    }
    if (key == LogicalKeyboardKey.digit6 || key == LogicalKeyboardKey.numpad6) {
      return '6';
    }
    if (key == LogicalKeyboardKey.digit7 || key == LogicalKeyboardKey.numpad7) {
      return '7';
    }
    if (key == LogicalKeyboardKey.digit8 || key == LogicalKeyboardKey.numpad8) {
      return '8';
    }
    if (key == LogicalKeyboardKey.digit9 || key == LogicalKeyboardKey.numpad9) {
      return '9';
    }
    return null;
  }

  @override
  void dispose() {
    _keyboardFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final hasError =
        widget.errorText != null && widget.errorText!.trim().isNotEmpty;

    return Focus(
      focusNode: _keyboardFocusNode,
      autofocus: widget.autofocus,
      onKeyEvent: _handleKeyEvent,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          if (_canInteract && !_keyboardFocusNode.hasFocus) {
            _keyboardFocusNode.requestFocus();
          }
        },
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: widget.maxWidth),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (widget.headerTitle != null) ...<Widget>[
                Text(
                  widget.headerTitle!,
                  textAlign: TextAlign.center,
                  style: (theme.textTheme.titleLarge ??
                          const TextStyle(fontSize: 18))
                      .copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                ),
                if (widget.headerSubtitle != null) ...<Widget>[
                  const SizedBox(height: 4),
                  Text(
                    widget.headerSubtitle!,
                    textAlign: TextAlign.center,
                    style: (theme.textTheme.bodyMedium ??
                            const TextStyle(fontSize: 14))
                        .copyWith(
                          color: AppTokens.inkMuted,
                        ),
                  ),
                ],
                const SizedBox(height: AppTokens.spaceMd),
              ],

              // Indikator Bulatan PIN (4-6 digit)
              Semantics(
                label:
                    '${_pin.length} dari maksimal ${widget.maxPinLength} digit PIN telah diisi',
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.spaceMd,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: hasError ? AppTokens.roseSoft : AppTokens.paper,
                    borderRadius: AppTokens.controlBorderRadius,
                    border: Border.all(
                      color: hasError ? AppTokens.danger : AppTokens.ink,
                      width: AppTokens.tactileBorderWidth,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List<Widget>.generate(
                          widget.maxPinLength,
                          (index) {
                            final isFilled = index < _pin.length;
                            final isOptionalSlot =
                                index >= widget.minPinLength;
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                              ),
                              child: _PinDotIndicator(
                                isFilled: isFilled,
                                isOptionalSlot: isOptionalSlot,
                                hasError: hasError,
                                disableAnimations: disableAnimations,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.minPinLength == widget.maxPinLength
                            ? 'Masukkan ${widget.maxPinLength} digit PIN'
                            : 'PIN ${widget.minPinLength}-${widget.maxPinLength} digit (${_pin.length}/${widget.maxPinLength})',
                        style: AppTokens.tabularStyle(
                          (theme.textTheme.labelSmall ??
                                  const TextStyle(fontSize: 11))
                              .copyWith(
                                color: hasError
                                    ? AppTokens.dangerText
                                    : AppTokens.inkMuted,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              if (hasError) ...<Widget>[
                const SizedBox(height: AppTokens.spaceSm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppTokens.roseSoft,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppTokens.danger,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.error_outline_rounded,
                        size: 18,
                        color: AppTokens.dangerText,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.errorText!,
                          style: (theme.textTheme.bodySmall ??
                                  const TextStyle(fontSize: 12))
                              .copyWith(
                                color: AppTokens.dangerText,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: AppTokens.spaceMd),

              // Baris 1: 1 - 2 - 3
              _buildDigitRow(const <String>['1', '2', '3']),
              const SizedBox(height: 10),

              // Baris 2: 4 - 5 - 6
              _buildDigitRow(const <String>['4', '5', '6']),
              const SizedBox(height: 10),

              // Baris 3: 7 - 8 - 9
              _buildDigitRow(const <String>['7', '8', '9']),
              const SizedBox(height: 10),

              // Baris 4: Ulang - 0 - Hapus
              Row(
                children: <Widget>[
                  Expanded(
                    child: _KeypadActionButton(
                      height: widget.buttonHeight,
                      enabled: _canInteract && _pin.isNotEmpty,
                      semanticLabel: 'Kosongkan seluruh PIN',
                      isSubtle: true,
                      onTap: _clearAllWithFeedback,
                      child: Text(
                        'Ulang',
                        style: (theme.textTheme.labelLarge ??
                                const TextStyle(fontSize: 14))
                            .copyWith(
                              fontWeight: FontWeight.w800,
                              color: (_canInteract && _pin.isNotEmpty)
                                  ? AppTokens.ink
                                  : AppTokens.textMuted,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _KeypadDigitButton(
                      digit: '0',
                      height: widget.buttonHeight,
                      enabled:
                          _canInteract && _pin.length < widget.maxPinLength,
                      onTap: () => _appendDigit('0'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _KeypadActionButton(
                      height: widget.buttonHeight,
                      enabled: _canInteract && _pin.isNotEmpty,
                      semanticLabel: 'Hapus satu digit terakhir',
                      isSubtle: true,
                      onTap: _deleteLastDigit,
                      onLongPress: _clearAllWithFeedback,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(
                            Icons.backspace_outlined,
                            size: 19,
                            color: (_canInteract && _pin.isNotEmpty)
                                ? AppTokens.ink
                                : AppTokens.textMuted,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              'Hapus',
                              overflow: TextOverflow.ellipsis,
                              style: (theme.textTheme.labelMedium ??
                                      const TextStyle(fontSize: 12))
                                  .copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: (_canInteract && _pin.isNotEmpty)
                                        ? AppTokens.ink
                                        : AppTokens.textMuted,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppTokens.spaceMd),

              // Tombol Konfirmasi / Masuk Utama Bento Taktil
              Container(
                decoration: BoxDecoration(
                  borderRadius: AppTokens.controlBorderRadius,
                  boxShadow: _canSubmit ? AppTokens.tactileShadowSm : null,
                ),
                height: 54,
                child: FilledButton.icon(
                  onPressed: _canSubmit ? _submitPin : null,
                  icon: widget.isBusy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            color: AppTokens.ink,
                          ),
                        )
                      : Icon(widget.submitIcon, size: 20),
                  label: Text(
                    widget.isBusy ? 'Memverifikasi...' : widget.submitLabel,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDigitRow(List<String> digits) {
    final canAddMore = _canInteract && _pin.length < widget.maxPinLength;
    return Row(
      children: <Widget>[
        for (var i = 0; i < digits.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(width: 10),
          Expanded(
            child: _KeypadDigitButton(
              digit: digits[i],
              height: widget.buttonHeight,
              enabled: canAddMore,
              onTap: () => _appendDigit(digits[i]),
            ),
          ),
        ],
      ],
    );
  }
}

class _PinDotIndicator extends StatelessWidget {
  const _PinDotIndicator({
    required this.isFilled,
    required this.isOptionalSlot,
    required this.hasError,
    required this.disableAnimations,
  });

  final bool isFilled;
  final bool isOptionalSlot;
  final bool hasError;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    final fillColor = hasError ? AppTokens.danger : AppTokens.mint;
    final emptyBorderColor = hasError
        ? AppTokens.danger
        : (isOptionalSlot ? AppTokens.borderStrong : AppTokens.ink);

    return AnimatedContainer(
      duration: disableAnimations ? Duration.zero : AppTokens.fastTransition,
      curve: Curves.easeOutBack,
      width: isFilled ? 17 : 13,
      height: isFilled ? 17 : 13,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isFilled
            ? fillColor
            : (isOptionalSlot ? Colors.transparent : AppTokens.surface),
        border: Border.all(
          color: isFilled
              ? (hasError ? AppTokens.danger : AppTokens.ink)
              : emptyBorderColor,
          width: isFilled ? 2.0 : 1.5,
        ),
      ),
    );
  }
}

class _KeypadDigitButton extends StatelessWidget {
  const _KeypadDigitButton({
    required this.digit,
    required this.height,
    required this.enabled,
    required this.onTap,
  });

  final String digit;
  final double height;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _KeypadActionButton(
      height: height,
      enabled: enabled,
      semanticLabel: 'Angka $digit',
      onTap: onTap,
      child: Text(
        digit,
        style: AppTokens.tabularStyle(
          (theme.textTheme.headlineMedium ?? const TextStyle(fontSize: 24))
              .copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: enabled ? AppTokens.ink : AppTokens.textMuted,
                height: 1.1,
              ),
        ),
      ),
    );
  }
}

class _KeypadActionButton extends StatefulWidget {
  const _KeypadActionButton({
    required this.height,
    required this.enabled,
    required this.semanticLabel,
    required this.onTap,
    required this.child,
    this.onLongPress,
    this.isSubtle = false,
  });

  final double height;
  final bool enabled;
  final String semanticLabel;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final bool isSubtle;
  final Widget child;

  @override
  State<_KeypadActionButton> createState() => _KeypadActionButtonState();
}

class _KeypadActionButtonState extends State<_KeypadActionButton> {
  bool _isPressed = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final activelyPressed =
        widget.enabled && _isPressed && !disableAnimations;
    final targetOffset =
        activelyPressed ? const Offset(1.5, 1.5) : Offset.zero;

    final bgColor = !widget.enabled
        ? AppTokens.canvasSubtle
        : (_isPressed
              ? AppTokens.skySoft
              : (widget.isSubtle ? AppTokens.canvasSubtle : AppTokens.surface));

    final borderColor = !widget.enabled
        ? AppTokens.borderStrong
        : (_isFocused ? AppTokens.primary : AppTokens.ink);

    final shadows = !widget.enabled
        ? null
        : (_isPressed
              ? AppTokens.tactileShadowPressed
              : AppTokens.tactileShadowSm);

    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.semanticLabel,
      child: ExcludeSemantics(
        child: TweenAnimationBuilder<Offset>(
          tween: Tween<Offset>(begin: Offset.zero, end: targetOffset),
          duration: disableAnimations ? Duration.zero : AppTokens.pressDuration,
          curve: Curves.easeOutCubic,
          builder: (context, offset, child) {
            return Transform.translate(
              offset: offset,
              child: child,
            );
          },
          child: Container(
            height: widget.height,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: AppTokens.controlBorderRadius,
              border: Border.all(
                color: borderColor,
                width: _isFocused && widget.enabled
                    ? 2.2
                    : (widget.enabled ? AppTokens.tactileBorderWidth : 1.2),
              ),
              boxShadow: shadows,
            ),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                canRequestFocus: false,
                onTap: widget.enabled ? widget.onTap : null,
                onLongPress: widget.enabled ? widget.onLongPress : null,
                borderRadius: AppTokens.controlBorderRadius,
                splashColor: AppTokens.ink.withValues(alpha: 0.05),
                highlightColor: Colors.transparent,
                onHighlightChanged: (value) {
                  if (_isPressed != value) {
                    setState(() {
                      _isPressed = value;
                    });
                  }
                },
                onFocusChange: (focused) {
                  if (_isFocused != focused) {
                    setState(() {
                      _isFocused = focused;
                    });
                  }
                },
                child: Center(child: widget.child),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
