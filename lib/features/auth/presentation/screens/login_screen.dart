import 'package:car_store_flutter/features/auth/presentation/screens/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/light_theme.dart';
import '../../../../core/utils/validators.dart';
import '../provider/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'customer@carstore.com');
  final _passwordController = TextEditingController(text: 'customer123');
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      await context.read<AuthProvider>().login(
            email: _emailController.text.trim(),
            password: _passwordController.text,
            context: context,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.spacing24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppDimensions.spacing64),

                // Logo/Title
                Center(
                  child: Column(
                    children: [
                      Text(
                        AppStrings.appName,
                        style:
                            Theme.of(context).textTheme.displayMedium?.copyWith(
                                  color: AppColors.accentYellow,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: AppDimensions.spacing8),
                      Text(
                        AppStrings.signInToContinue,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.secondarySilver,
                            ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppDimensions.spacing48),

                // Email Field
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: AppStrings.email,
                    hintText: 'example@email.com',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: Validators.validateEmail,
                  textInputAction: TextInputAction.next,
                ),

                const SizedBox(height: AppDimensions.spacing20),

                // Password Field
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: AppStrings.password,
                    hintText: '••••••••',
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  validator: Validators.validatePassword,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _login(),
                ),

                const SizedBox(height: AppDimensions.spacing12),

                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // TODO: Implement forgot password
                    },
                    child: Text(
                      AppStrings.forgotPassword,
                      style: TextStyle(color: AppColors.accentYellow),
                    ),
                  ),
                ),

                const SizedBox(height: AppDimensions.spacing32),

                // Error Message
                if (authProvider.error != null)
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.spacing12),
                    decoration: BoxDecoration(
                      color: AppColors.accentRed.withOpacity(0.1),
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                      border: Border.all(
                          color: AppColors.accentRed.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: AppColors.accentRed,
                          size: 20,
                        ),
                        const SizedBox(width: AppDimensions.spacing8),
                        Expanded(
                          child: Text(
                            authProvider.error!,
                            style: TextStyle(color: AppColors.accentRed),
                          ),
                        ),
                      ],
                    ),
                  ),

                if (authProvider.error != null)
                  const SizedBox(height: AppDimensions.spacing20),

                // Login Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: authProvider.isLoading ? null : _login,
                    child: authProvider.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Text(AppStrings.signIn),
                  ),
                ),

                const SizedBox(height: AppDimensions.spacing24),

                // Register Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.dontHaveAccount,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        //  '/register'
                        Navigator.push(context,MaterialPageRoute(builder: (context) =>  const RegisterScreen(),));
                      },
                      child: Text(
                        AppStrings.signUp,
                        style: TextStyle(
                          color: AppColors.accentYellow,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppDimensions.spacing32),

                // Social Login
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                            child: Divider(color: AppColors.secondarySilver)),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppDimensions.spacing16),
                          child: Text(
                            AppStrings.or,
                            style: TextStyle(color: AppColors.secondarySilver),
                          ),
                        ),
                        Expanded(
                            child: Divider(color: AppColors.secondarySilver)),
                      ],
                    ),

                    const SizedBox(height: AppDimensions.spacing20),

                    // Google Sign In
                    OutlinedButton.icon(
                      onPressed: () {
                        // TODO: Implement Google sign in
                      },
                      icon: const Icon(Icons.g_mobiledata),
                      label: const Text(AppStrings.continueWithGoogle),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(
                            double.infinity, AppDimensions.buttonHeight),
                        side:
                            const BorderSide(color: AppColors.secondarySilver),
                      ),
                    ),

                    const SizedBox(height: AppDimensions.spacing12),

                    // Apple Sign In
                    OutlinedButton.icon(
                      onPressed: () {
                        // TODO: Implement Apple sign in
                      },
                      icon: const Icon(Icons.apple),
                      label: const Text(AppStrings.continueWithApple),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(
                            double.infinity, AppDimensions.buttonHeight),
                        side:
                            const BorderSide(color: AppColors.secondarySilver),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
