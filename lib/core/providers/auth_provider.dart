import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/auth_models.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import 'api_provider.dart';

part 'auth_provider.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  Future<User?> build() async {
    // Check if user is already authenticated
    final token = await ref.read(apiServiceProvider).getStoredToken();
    if (token != null) {
      try {
        // Try to get stored user data
        final storage = const FlutterSecureStorage();
        final userData = await storage.read(key: 'user_data');
        if (userData != null) {
          final user = User.fromJson(jsonDecode(userData));
          return user;
        }
      } catch (e) {
        // If user data is corrupted, clear tokens
        await ref.read(apiServiceProvider).clearTokens();
      }
    }
    return null;
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    
    try {
      final request = LoginRequest(email: email, password: password);
      final response = await ref.read(apiServiceProvider).login(request);
      state = AsyncData(response.user);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  Future<void> signup(SignupRequest request) async {
    state = const AsyncLoading();
    
    try {
      final response = await ref.read(apiServiceProvider).signup(request);
      state = AsyncData(response.user);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  Future<void> logout() async {
    try {
      await ref.read(apiServiceProvider).logout();
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  void clearError() {
    if (state.hasError) {
      state = AsyncData(state.value);
    }
  }
}

@riverpod
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  ThemeMode build() {
    return ThemeMode.system;
  }

  void toggleTheme() {
    switch (state) {
      case ThemeMode.light:
        state = ThemeMode.dark;
        break;
      case ThemeMode.dark:
        state = ThemeMode.light;
        break;
      case ThemeMode.system:
        state = ThemeMode.light;
        break;
    }
  }

  void setTheme(ThemeMode themeMode) {
    state = themeMode;
  }
}

// Provider for API service - moved to api_provider.dart

// Provider for current user
@riverpod
User? currentUser(CurrentUserRef ref) {
  final authState = ref.watch(authNotifierProvider);
  return authState.value;
}

// Provider for user role
@riverpod
UserRole? userRole(UserRoleRef ref) {
  final user = ref.watch(currentUserProvider);
  return user?.role;
}

// Provider for checking if user is owner
@riverpod
bool isOwner(IsOwnerRef ref) {
  final role = ref.watch(userRoleProvider);
  return role == UserRole.owner;
}

// Provider for checking if user is provider
@riverpod
bool isProvider(IsProviderRef ref) {
  final role = ref.watch(userRoleProvider);
  return role == UserRole.provider;
}

// Provider for checking if user is tenant
@riverpod
bool isTenant(IsTenantRef ref) {
  final role = ref.watch(userRoleProvider);
  return role == UserRole.tenant;
}

// Provider for checking if user is admin (owner or provider)
@riverpod
bool isAdmin(IsAdminRef ref) {
  final role = ref.watch(userRoleProvider);
  return role == UserRole.owner || role == UserRole.provider;
}

// Provider for checking if user is customer (tenant)
@riverpod
bool isCustomer(IsCustomerRef ref) {
  final role = ref.watch(userRoleProvider);
  return role == UserRole.tenant;
}

// Provider for checking if user is authenticated
@riverpod
bool isAuthenticated(IsAuthenticatedRef ref) {
  final user = ref.watch(currentUserProvider);
  return user != null;
}
