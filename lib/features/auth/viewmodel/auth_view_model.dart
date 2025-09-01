import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// State class for authentication
class AuthState {
  final bool isLoading;
  final String? errorMessage;
  final bool isLoggedIn;
  final bool isPasswordVisible;

  const AuthState({
    this.isLoading = false,
    this.errorMessage,
    this.isLoggedIn = false,
    this.isPasswordVisible = false,
  });

  AuthState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool? isLoggedIn,
    bool? isPasswordVisible,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    );
  }
}

/// Provider for the auth state
final authProvider = StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  return AuthViewModel();
});

/// View model for authentication
class AuthViewModel extends StateNotifier<AuthState> {
  // Controllers for form fields
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  // Focus nodes for form fields
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();

  AuthViewModel() : super(const AuthState());

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    nameFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  /// Toggle password visibility
  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
  }

  /// Reset error message
  void resetError() {
    state = state.copyWith(errorMessage: null);
  }

  /// Login with email and password
  Future<bool> loginWithEmailAndPassword() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Please enter both email and password.',
        isLoading: false,
      );
      return false;
    }

    // Set loading state
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // TODO: Implement actual Firebase authentication
      // This is a simulation for demonstration purposes
      await Future.delayed(const Duration(seconds: 2));
      
      // Check for demo credentials (for testing purposes)
      if (emailController.text == 'test@example.com' && 
          passwordController.text == 'password') {
        state = state.copyWith(isLoading: false, isLoggedIn: true);
        return true;
      } else {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'Invalid email or password.',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'An error occurred. Please try again.',
      );
      return false;
    }
  }

  /// Sign in with Google
  Future<bool> signInWithGoogle() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      // TODO: Implement actual Google authentication
      await Future.delayed(const Duration(seconds: 2));
      
      // Simulated success
      state = state.copyWith(isLoading: false, isLoggedIn: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false, 
        errorMessage: 'Google sign-in failed.',
      );
      return false;
    }
  }

  /// Sign in with Apple
  Future<bool> signInWithApple() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      // TODO: Implement actual Apple authentication
      await Future.delayed(const Duration(seconds: 2));
      
      // Simulated success
      state = state.copyWith(isLoading: false, isLoggedIn: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false, 
        errorMessage: 'Apple sign-in failed.',
      );
      return false;
    }
  }
  
  /// Sign up with email and password
  Future<bool> signUpWithEmailAndPassword() async {
    // Validate inputs
    if (emailController.text.isEmpty || 
        passwordController.text.isEmpty ||
        nameController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Please fill in all fields.',
        isLoading: false,
      );
      return false;
    }
    
    // Check if passwords match
    if (passwordController.text != confirmPasswordController.text) {
      state = state.copyWith(
        errorMessage: 'Passwords do not match.',
        isLoading: false,
      );
      return false;
    }
    
    // Set loading state
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // TODO: Implement actual Firebase authentication registration
      // This is a simulation for demonstration purposes
      await Future.delayed(const Duration(seconds: 2));
      
      // Simulated successful registration
      state = state.copyWith(isLoading: false, isLoggedIn: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Registration failed. Please try again.',
      );
      return false;
    }
  }
}
