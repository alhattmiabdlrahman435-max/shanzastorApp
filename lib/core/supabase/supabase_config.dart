import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Supabase Configuration
///
/// Uses environment variables from .env file for security
/// Never commit .env file to version control
class SupabaseConfig {
  /// Supabase Project URL
  static String get supabaseUrl =>
      dotenv.env['SUPABASE_URL'] ?? 'https://lfjszkybbevleeubunpf.supabase.co';

  /// Supabase Anonymous Key (safe to expose in client)
  static String get supabaseAnonKey =>
      dotenv.env['SUPABASE_ANON_KEY'] ??
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxmanN6a3liYmV2bGVldWJ1bnBmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTQ0ODg2NTUsImV4cCI6MjExMDA2NDY1NX0._o9yd3Hj18F4BBOcDSIUYkpBwT8YUZaAYSjyn9eG1NY';

  // Storage bucket names
  static const String productImagesBucket = 'product-images';
  static const String categoryImagesBucket = 'category-images';
  static const String brandLogosBucket = 'brand-logos';
  static const String bannerImagesBucket = 'banner-images';
  static const String avatarsBucket = 'avatars';
  static const String reviewImagesBucket = 'review-images';
  static const String paymentReceiptsBucket = 'payment-receipts';
  static const String chatAttachmentsBucket = 'chat-attachments';
}
