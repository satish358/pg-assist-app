import 'package:flutter/material.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';
import 'main_navigation_screen.dart';
import 'owner_onboarding_screen.dart';

class LoginScreen extends StatefulWidget {
  final bool startOnSignup;
  const LoginScreen({super.key, this.startOnSignup = false});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  late bool _isLogin;
  final _formKey = GlobalKey<FormState>();
  
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _contactController = TextEditingController();
  
  String _selectedRole = 'CUSTOMER'; // CUSTOMER or OWNER
  bool _rememberMe = false;
  bool _obscurePassword = true;

  final AppState _appState = AppState();

  @override
  void initState() {
    super.initState();
    _isLogin = !widget.startOnSignup;
    _appState.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _appState.removeListener(_onStateChanged);
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  void _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      try {
        if (_isLogin) {
          await _appState.login(
            _emailController.text.trim(),
            _passwordController.text,
          );
        } else {
          await _appState.register(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text,
            contactNumber: _contactController.text.trim(),
            role: _selectedRole,
          );
        }

        if (mounted) {
          final targetScreen = (!_isLogin && _selectedRole == 'OWNER')
              ? const OwnerOnboardingScreen()
              : const MainNavigationScreen();

          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => targetScreen),
            (route) => false,
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.toString().replaceAll('Exception: ', '')),
              backgroundColor: AppColors.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(minHeight: size.height),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              // Header
              Text(
                'STAY FIND',
                style: theme.textTheme.displayLarge?.copyWith(
                  color: AppColors.primary,
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _isLogin 
                  ? 'Welcome back! Please enter your details.'
                  : 'Create an account to start your journey.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 36),

              // Animated Tab Switcher
              Container(
                padding: const EdgeInsets.all(4.0),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isLogin = true),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          decoration: BoxDecoration(
                            color: _isLogin ? AppColors.surfaceLowest : Colors.transparent,
                            borderRadius: BorderRadius.circular(12.0),
                            boxShadow: _isLogin ? AppTheme.shadowLevel1 : null,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Login',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: _isLogin ? AppColors.primary : AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isLogin = false),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          decoration: BoxDecoration(
                            color: !_isLogin ? AppColors.surfaceLowest : Colors.transparent,
                            borderRadius: BorderRadius.circular(12.0),
                            boxShadow: !_isLogin ? AppTheme.shadowLevel1 : null,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Sign Up',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: !_isLogin ? AppColors.primary : AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Form fields
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Name Field (Only visible on Sign Up)
                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      child: _isLogin
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Full Name',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  TextFormField(
                                    controller: _nameController,
                                    textInputAction: TextInputAction.next,
                                    keyboardType: TextInputType.name,
                                    decoration: const InputDecoration(
                                      hintText: 'Jane Doe',
                                      prefixIcon: Icon(Icons.person_outline, color: AppColors.outline),
                                    ),
                                    validator: (val) {
                                      if (!_isLogin && (val == null || val.isEmpty)) {
                                        return 'Please enter your name';
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                    ),

                    // Email Field
                    Text(
                      'Email Address',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _emailController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'hello@example.com',
                        prefixIcon: Icon(Icons.mail_outline, color: AppColors.outline),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Password Field
                    Text(
                      'Password',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _passwordController,
                      textInputAction: _isLogin ? TextInputAction.done : TextInputAction.next,
                      obscureText: _obscurePassword,
                      onFieldSubmitted: (_) => _submit(),
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline, color: AppColors.outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                            color: AppColors.outline,
                          ),
                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (val.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Contact Number Field (Only visible on Sign Up)
                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      child: _isLogin
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Contact Number',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  TextFormField(
                                    controller: _contactController,
                                    textInputAction: TextInputAction.next,
                                    keyboardType: TextInputType.phone,
                                    decoration: const InputDecoration(
                                      hintText: '+919876543210',
                                      prefixIcon: Icon(Icons.phone_outlined, color: AppColors.outline),
                                    ),
                                    validator: (val) {
                                      if (!_isLogin) {
                                        if (val == null || val.isEmpty) {
                                          return 'Please enter your contact number';
                                        }
                                        if (!RegExp(r'^[+]?[0-9]{10,15}$').hasMatch(val)) {
                                          return 'Enter a valid phone number (10-15 digits)';
                                        }
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                    ),

                    // Role Selection Field (Only visible on Sign Up)
                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      child: _isLogin
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'I want to register as',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () => setState(() => _selectedRole = 'CUSTOMER'),
                                          child: AnimatedContainer(
                                            duration: const Duration(milliseconds: 200),
                                            padding: const EdgeInsets.symmetric(vertical: 12.0),
                                            decoration: BoxDecoration(
                                              color: _selectedRole == 'CUSTOMER'
                                                  ? AppColors.primary.withOpacity(0.08)
                                                  : AppColors.surfaceLowest,
                                              border: Border.all(
                                                color: _selectedRole == 'CUSTOMER'
                                                    ? AppColors.primary
                                                    : AppColors.outlineVariant,
                                                width: _selectedRole == 'CUSTOMER' ? 2 : 1,
                                              ),
                                              borderRadius: BorderRadius.circular(12.0),
                                            ),
                                            child: Column(
                                              children: [
                                                Icon(
                                                  Icons.person_pin_outlined,
                                                  color: _selectedRole == 'CUSTOMER'
                                                      ? AppColors.primary
                                                      : AppColors.outline,
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  'Tenant / Customer',
                                                  style: theme.textTheme.bodySmall?.copyWith(
                                                    color: _selectedRole == 'CUSTOMER'
                                                        ? AppColors.primary
                                                        : AppColors.onSurfaceVariant,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () => setState(() => _selectedRole = 'OWNER'),
                                          child: AnimatedContainer(
                                            duration: const Duration(milliseconds: 200),
                                            padding: const EdgeInsets.symmetric(vertical: 12.0),
                                            decoration: BoxDecoration(
                                              color: _selectedRole == 'OWNER'
                                                  ? AppColors.primary.withOpacity(0.08)
                                                  : AppColors.surfaceLowest,
                                              border: Border.all(
                                                color: _selectedRole == 'OWNER'
                                                    ? AppColors.primary
                                                    : AppColors.outlineVariant,
                                                width: _selectedRole == 'OWNER' ? 2 : 1,
                                              ),
                                              borderRadius: BorderRadius.circular(12.0),
                                            ),
                                            child: Column(
                                              children: [
                                                Icon(
                                                  Icons.home_work_outlined,
                                                  color: _selectedRole == 'OWNER'
                                                      ? AppColors.primary
                                                      : AppColors.outline,
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  'PG Owner',
                                                  style: theme.textTheme.bodySmall?.copyWith(
                                                    color: _selectedRole == 'OWNER'
                                                        ? AppColors.primary
                                                        : AppColors.onSurfaceVariant,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                    ),

                    // Remember Me / Forgot Password (Login Only)
                    if (_isLogin)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: Checkbox(
                                  value: _rememberMe,
                                  onChanged: (val) => setState(() => _rememberMe = val ?? false),
                                  activeColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Remember me',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text('Forgot Password?'),
                          ),
                        ],
                      ),
                    
                    const SizedBox(height: 24),

                    // Submit Button
                    ElevatedButton(
                      onPressed: _appState.isLoading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      child: _appState.isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(_isLogin ? 'SIGN IN' : 'CREATE ACCOUNT'),
                                const SizedBox(width: 8),
                                Icon(
                                  _isLogin ? Icons.arrow_forward : Icons.person_add_outlined,
                                  size: 18,
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),

              // Divider
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: Row(
                  children: [
                    const Expanded(child: Divider(color: AppColors.outlineVariant, thickness: 0.5)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'Or continue with',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppColors.outline,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider(color: AppColors.outlineVariant, thickness: 0.5)),
                  ],
                ),
              ),

              // Social Logins
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        side: const BorderSide(color: AppColors.outlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.network(
                            'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/24px-Google_%22G%22_logo.svg.png',
                            height: 18,
                            width: 18,
                            errorBuilder: (context, _, __) => const Icon(Icons.g_mobiledata),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Google',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        side: const BorderSide(color: AppColors.outlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.apple, color: Colors.black, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Apple',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),
              
              // Footer
              Text(
                'By continuing, you agree to STAY FIND\'s Terms of Service and Privacy Policy.',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: AppColors.onSurfaceVariant.withOpacity(0.8),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
