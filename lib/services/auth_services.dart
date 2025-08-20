import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';

final SupabaseClient supabase = Supabase.instance.client;

/// Sign Up (Daftar Akun Baru)
Future<void> signUpUser(BuildContext context, String email, String password) async {
  try {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );

    if (response.user != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sign up berhasil! Silakan verifikasi email Anda.')),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sign up gagal: $e')),
    );
  }
}

/// Sign In (Login)
Future<void> signInUser(BuildContext context, String email, String password) async {
  try {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login berhasil!')),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Login gagal: $e')),
    );
  }
}

/// Sign Out (Logout)
Future<void> signOutUser(BuildContext context) async {
  try {
    await supabase.auth.signOut();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Logout berhasil!')),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Logout gagal: $e')),
    );
  }
}
