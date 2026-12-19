import 'package:supabase_flutter/supabase_flutter.dart';

/// Konfigurasi cloud Supabase dengan fallback aman 100% offline.
///
/// Diberikan saat build/run melalui:
/// `--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...`
class SupabaseConfig {
  SupabaseConfig._();

  static const String url = String.fromEnvironment('SUPABASE_URL');
  static const String anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static bool _initialized = false;

  /// Bernilai `true` hanya bila URL dan anon key tersedia dari environment.
  /// Bila `false` (misal mode offline murni), seluruh fitur tetap berjalan
  /// di atas SQLite lokal tanpa error.
  static bool get isConfigured =>
      url.trim().isNotEmpty && anonKey.trim().isNotEmpty;

  /// Bernilai `true` apabila SDK Supabase sudah berhasil diinisialisasi.
  static bool get isInitialized => _initialized;

  /// Menginisialisasi Supabase hanya bila kredensial telah dikonfigurasi.
  /// Mengembalikan `false` tanpa melempar error jika belum dikonfigurasi.
  static Future<bool> initIfConfigured() async {
    if (!isConfigured) {
      return false;
    }
    if (_initialized) {
      return true;
    }
    await Supabase.initialize(
      url: url.trim(),
      publishableKey: anonKey.trim(),
    );
    _initialized = true;
    return true;
  }

  /// Mengembalikan instance `SupabaseClient` bila sudah siap, atau `null`
  /// saat berjalan dalam mode offline murni.
  static SupabaseClient? get clientOrNull {
    if (!_initialized) {
      return null;
    }
    return Supabase.instance.client;
  }
}
