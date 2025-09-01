import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gitbizcreditsapp/core/themes/app_theme.dart';
import 'package:gitbizcreditsapp/core/widgets/app_button.dart';
import 'package:gitbizcreditsapp/features/auth/viewmodel/auth_view_model.dart';
// import 'package:google_fonts/google_fonts.dart';

class SignupPage extends ConsumerWidget {
  final VoidCallback? onDashboardNavigate;
  final VoidCallback? onForgotPassword;
  final VoidCallback? onCreateAccount;

  const SignupPage({
    Key? key,
    this.onDashboardNavigate,
    this.onForgotPassword,
    this.onCreateAccount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final authViewModel = ref.read(authProvider.notifier);
    
    // Check if logged in and navigate if needed
    if (authState.isLoggedIn && onDashboardNavigate != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        onDashboardNavigate!();
      });
    }

    return GestureDetector(
      onTap: () {
        // Hide keyboard when tapping outside of text fields
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColors.secondaryBackground,
        body: SafeArea(
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                flex: 8,
                child: Container(
                  width: 100,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.secondaryBackground,
                  ),
                  alignment: AlignmentDirectional(0, -1),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildHeader(context),
                        _buildLoginForm(context, ref),
                      ],
                    ).animate().fade(
                      duration: 300.ms,
                      delay: 100.ms,
                    ).moveY(
                      begin: 60,
                      duration: 300.ms,
                      curve: Curves.easeInOut,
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 44, left: 55),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 602),
        decoration: BoxDecoration(
          color: AppColors.secondaryBackground,
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
        ),
        alignment: AlignmentDirectional(-1, 0),
        child: InkWell(
          onTap: onDashboardNavigate,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/images/headerdev.png',
              width: 300,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginForm(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final authViewModel = ref.read(authProvider.notifier);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 570),
        decoration: BoxDecoration(
          color: AppColors.secondaryBackground,
          boxShadow: [
            BoxShadow(
              blurRadius: 4,
              color: Color(0x33000000),
              offset: Offset(0, 2),
            )
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Signup',
                style: AppTheme.title1,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 24),
                child: Text(
                  'Fill out the information below in order to create your account.',
                  style: AppTheme.bodyText2,
                ),
              ),
              
              // Error message if any
              if (authState.errorMessage != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Color(0xFFFEEEEE),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Color(0xFFFF5963),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    authState.errorMessage!,
                    style: AppTheme.bodyText2.copyWith(
                      color: Color(0xFFFF5963),
                    ),
                  ),
                ),
              
              // Email field
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextFormField(
                  controller: authViewModel.emailController,
                  focusNode: authViewModel.emailFocusNode,
                  obscureText: false,
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    hintText: 'Enter your email...',
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.lineColor,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: AppColors.secondaryBackground,
                    contentPadding: const EdgeInsets.all(24),
                  ),
                  style: AppTheme.bodyText1,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (_) => authViewModel.resetError(),
                ),
              ),

              // Name Field
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextFormField(
                  controller: authViewModel.nameController,
                  focusNode: authViewModel.nameFocusNode,
                  obscureText: false,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    hintText: 'Enter your name...',
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.lineColor,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: AppColors.secondaryBackground,
                    contentPadding: const EdgeInsets.all(24),
                  ),
                  style: AppTheme.bodyText1,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (_) => authViewModel.resetError(),
                ),
              ),
              
              // Password field
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextFormField(
                  controller: authViewModel.passwordController,
                  focusNode: authViewModel.passwordFocusNode,
                  obscureText: !authState.isPasswordVisible,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password...',
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.lineColor,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: AppColors.secondaryBackground,
                    contentPadding: const EdgeInsets.all(24),
                    suffixIcon: InkWell(
                      onTap: authViewModel.togglePasswordVisibility,
                      child: Icon(
                        authState.isPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.secondaryText,
                        size: 22,
                      ),
                    ),
                  ),
                  style: AppTheme.bodyText1,
                  onChanged: (_) => authViewModel.resetError(),
                ),
              ),

              // Confirm Password Field
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextFormField(
                  controller: authViewModel.confirmPasswordController,
                  focusNode: authViewModel.confirmPasswordFocusNode,
                  obscureText: false,
                  decoration: InputDecoration(
                    labelText: 'Confirm Password',
                    hintText: 'Re-enter your password...',
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.lineColor,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: AppColors.secondaryBackground,
                    contentPadding: const EdgeInsets.all(24),
                  ),
                  style: AppTheme.bodyText1,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (_) => authViewModel.resetError(),
                ),
              ),
              
              // Forgot Password Link
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: onForgotPassword,
                    child: Text(
                      'Forgot Password?',
                      style: AppTheme.bodyText1.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              
              // Login Button
              Padding(
                padding: const EdgeInsets.only(top: 24, bottom: 12),
                child: AppButton(
                  text: 'Sign Up',
                  onPressed: authState.isLoading
                      ? null
                      : () async {
                          bool success = await authViewModel.signUpWithEmailAndPassword();
                          if (success && onDashboardNavigate != null) {
                            onDashboardNavigate!();
                          }
                        },
                  isLoading: authState.isLoading,
                  width: double.infinity,
                  height: 50,
                  color: AppColors.primary,
                  textColor: Colors.white,
                  borderRadius: 8,
                ),
              ),
              
              // Or divider
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 1,
                      color: AppColors.lineColor,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'OR',
                        style: AppTheme.bodyText2.copyWith(
                          color: AppColors.primaryText,
                        ),
                      ),
                    ),
                    Container(
                      width: 100,
                      height: 1,
                      color: AppColors.lineColor,
                    ),
                  ],
                ),
              ),
              
              // Social Login Buttons
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Google Button
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: AppButton(
                        text: 'Google',
                        icon: FaIcon(
                          FontAwesomeIcons.google,
                          size: 20,
                        ),
                        iconPosition: IconPosition.left,
                        onPressed: authState.isLoading
                            ? null
                            : () async {
                                bool success = await authViewModel.signInWithGoogle();
                                if (success && onDashboardNavigate != null) {
                                  onDashboardNavigate!();
                                }
                              },
                        isLoading: authState.isLoading,
                        height: 50,
                        color: Colors.white,
                        textColor: AppColors.primaryText,
                        borderRadius: 8,
                        borderColor: AppColors.lineColor,
                      ),
                    ),
                  ),
                  
                  // Apple Button
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: AppButton(
                        text: 'Apple',
                        icon: FaIcon(
                          FontAwesomeIcons.apple,
                          size: 20,
                        ),
                        iconPosition: IconPosition.left,
                        onPressed: authState.isLoading
                            ? null
                            : () async {
                                bool success = await authViewModel.signInWithApple();
                                if (success && onDashboardNavigate != null) {
                                  onDashboardNavigate!();
                                }
                              },
                        isLoading: authState.isLoading,
                        height: 50,
                        color: Colors.white,
                        textColor: AppColors.primaryText,
                        borderRadius: 8,
                        borderColor: AppColors.lineColor,
                      ),
                    ),
                  ),
                ],
              ),
              
              // Signin Account link
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Have an account?',
                      style: AppTheme.bodyText1,
                    ),
                    InkWell(
                      onTap: onCreateAccount,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          'Sign In',
                          style: AppTheme.bodyText1.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
