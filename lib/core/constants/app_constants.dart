class AppConstants {
  AppConstants._();

  // App info
  static const appName = 'Totoo';
  static const appVersion = '1.0.0';

  // Local storage keys
  static const keyOnboardingComplete = 'onboarding_complete';
  static const keyAgeGroup = 'age_group';
  static const keyUserId = 'user_id';

  // Free content limits
  static const freeTemplateCount = 3;
  static const freeDrawingEnabled = true;

  // Drawing defaults
  static const defaultBrushSize = 5.0;
  static const minBrushSize = 2.0;
  static const maxBrushSize = 30.0;

  // Supabase (replace with real values)
  static const supabaseUrl = 'YOUR_SUPABASE_URL';
  static const supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  // Spacing system
  static const spacingXs = 4.0;
  static const spacingSm = 8.0;
  static const spacingMd = 16.0;
  static const spacingLg = 24.0;
  static const spacingXl = 32.0;
  static const spacingXxl = 48.0;

  // Border radius
  static const radiusSm = 8.0;
  static const radiusMd = 16.0;
  static const radiusLg = 24.0;
  static const radiusXl = 32.0;
}
