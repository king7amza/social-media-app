import 'package:social_media_app/features/auth/models/user_data_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthServices {
  Future<void> signIn({required String email, required String password});
  Future<void> signUp({required String email, required String password});
  Future<void> signOut();
  Future<void> resetPassword({required String email});
  Future<UserDataModel?> getCurrentUserData();
}

class AuthServicesImpl implements AuthServices {
  final SupabaseClient supabase = Supabase.instance.client;
  @override
  Future<void> signIn({required String email, required String password}) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw Exception('Failed to sign in');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> signUp({required String email, required String password}) async {
    try {
      final response = await supabase.auth.signUp(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw Exception('Failed to sign up');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await Supabase.instance.client.auth.signOut();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> resetPassword({required String email}) async {
    try {
      await supabase.auth.resetPasswordForEmail(email);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserDataModel?> getCurrentUserData() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('No user is currently signed in');
      }
      final response = await supabase
          .from('users')
          .select()
          .eq('id', user.id)
          .single();
      if (response.keys.isEmpty) {
        throw Exception('User data not found');
      }
      return UserDataModel.fromMap(response);
    } catch (e) {
      rethrow;
    }
  }
}
