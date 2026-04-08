import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:totoo/core/constants/app_constants.dart';

/// Supabase client wrapper
class SupabaseService {
  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: AppConstants.supabaseUrl,
      anonKey: AppConstants.supabaseAnonKey,
    );
  }

  // Auth
  Future<AuthResponse> signUp(String email, String password) {
    return client.auth.signUp(email: email, password: password);
  }

  Future<AuthResponse> signIn(String email, String password) {
    return client.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signOut() => client.auth.signOut();

  User? get currentUser => client.auth.currentUser;

  // User profiles
  Future<void> createProfile({
    required String userId,
    required String ageGroup,
  }) async {
    await client.from('user_profiles').upsert({
      'id': userId,
      'age_group': ageGroup,
    });
  }

  Future<Map<String, dynamic>?> getProfile(String userId) async {
    final response = await client
        .from('user_profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();
    return response;
  }
}
