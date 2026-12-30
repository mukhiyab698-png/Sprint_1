import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_header.dart';
import 'dashboard_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _hidePassword = true;
  bool _hideConfirmPassword = true;
  bool _agreedToTerms = false;
  bool _showTermsError = false;

  int get _passwordScore {
    final password = _passwordController.text;
    return [
      password.length >= 8,
      RegExp(r'[A-Za-z]').hasMatch(password),
      RegExp(r'\d').hasMatch(password),
    ].where((isMet) => isMet).length;
  }

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_passwordChanged);
  }

  @override
  void dispose() {
    _passwordController.removeListener(_passwordChanged);
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _passwordChanged() {
    setState(() {});
  }

  void _createAccount() {
    final isValid = _formKey.currentState!.validate();
    if (!isValid || !_agreedToTerms) {
      setState(() => _showTermsError = !_agreedToTerms);
      return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const DashboardScreen()),
      (route) => false,
    );
  }

  void _showPolicy(String title) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title, style: Theme.of(context).textTheme.titleLarge),
        content: const Text(
          'This preview does not save personal information. Full Terms and '
          'Privacy details will be provided before account registration is '
          'available.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final passwordColor = switch (_passwordScore) {
      1 => Colors.redAccent,
      2 => const Color(0xFFB77A1A),
      3 => MithilaColors.green,
      _ => MithilaColors.line,
    };
    final passwordLabel = switch (_passwordScore) {
      1 => 'Weak',
      2 => 'Fair',
      3 => 'Strong',
      _ => 'Not set',
    };

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(26, 12, 26, 30),
                children: [
                  ScreenHeader(
                    onBack: () => Navigator.of(context).pop(),
                    showBrand: false,
                  ),
                  const SizedBox(height: 8),
                  const Center(child: BrandMark(size: 62)),
                  const SizedBox(height: 12),
                  const Center(
                    child: Text(
                      'FROM MITHILA, WITH LOVE',
                      style: TextStyle(
                        color: MithilaColors.green,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    'Join the Mithila family',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: MithilaColors.greenDark,
                      fontSize: 26,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Create an account for a little goodness, every day.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: MithilaColors.muted, fontSize: 12),
                  ),
                  const SizedBox(height: 23),
                  const _FieldLabel('Full name'),
                  const SizedBox(height: 7),
                  TextFormField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      hintText: 'Enter your full name',
                      prefixIcon: Icon(Icons.person_outline, size: 19),
                    ),
                    validator: (value) {
                      if ((value ?? '').trim().isEmpty) {
                        return 'Enter your full name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),
                  const _FieldLabel('Email address'),
                  const SizedBox(height: 7),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autocorrect: false,
                    decoration: const InputDecoration(
                      hintText: 'you@example.com',
                      prefixIcon: Icon(Icons.mail_outline, size: 19),
                    ),
                    validator: (value) {
                      final email = value?.trim() ?? '';
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                          .hasMatch(email)) {
                        return 'Enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      const Expanded(child: _FieldLabel('Password')),
                      Text(
                        passwordLabel,
                        style: TextStyle(
                          color: passwordColor == MithilaColors.line
                              ? MithilaColors.muted
                              : passwordColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _hidePassword,
                    textInputAction: TextInputAction.next,
                    autocorrect: false,
                    decoration: InputDecoration(
                      hintText: 'Create a password',
                      prefixIcon: const Icon(Icons.lock_outline, size: 19),
                      suffixIcon: IconButton(
                        tooltip: _hidePassword
                            ? 'Show password'
                            : 'Hide password',
                        onPressed: () {
                          setState(() => _hidePassword = !_hidePassword);
                        },
                        icon: Icon(
                          _hidePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: MithilaColors.muted,
                          size: 19,
                        ),
                      ),
                    ),
                    validator: (value) {
                      final password = value ?? '';
                      if (password.length < 8) {
                        return 'Use at least 8 characters';
                      }
                      if (!RegExp(r'[A-Za-z]').hasMatch(password) ||
                          !RegExp(r'\d').hasMatch(password)) {
                        return 'Include at least one letter and one number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 9),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: LinearProgressIndicator(
                      value: _passwordScore / 3,
                      minHeight: 5,
                      backgroundColor: MithilaColors.line,
                      valueColor: AlwaysStoppedAnimation<Color>(passwordColor),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const _FieldLabel('Confirm password'),
                  const SizedBox(height: 7),
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: _hideConfirmPassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _createAccount(),
                    decoration: InputDecoration(
                      hintText: 'Enter your password again',
                      prefixIcon: const Icon(Icons.lock_outline, size: 19),
                      suffixIcon: IconButton(
                        tooltip: _hideConfirmPassword
                            ? 'Show password'
                            : 'Hide password',
                        onPressed: () {
                          setState(() {
                            _hideConfirmPassword = !_hideConfirmPassword;
                          });
                        },
                        icon: Icon(
                          _hideConfirmPassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: MithilaColors.muted,
                          size: 19,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 24,
                        height: 30,
                        child: Checkbox(
                          value: _agreedToTerms,
                          onChanged: (value) {
                            setState(() {
                              _agreedToTerms = value ?? false;
                              _showTermsError = false;
                            });
                          },
                          activeColor: MithilaColors.green,
                          side: const BorderSide(color: MithilaColors.muted),
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              const Text(
                                'I agree to the ',
                                style: TextStyle(
                                  color: MithilaColors.muted,
                                  fontSize: 11,
                                ),
                              ),
                              _PolicyLink(
                                label: 'Terms',
                                onTap: () => _showPolicy('Terms of service'),
                              ),
                              const Text(
                                ' and ',
                                style: TextStyle(
                                  color: MithilaColors.muted,
                                  fontSize: 11,
                                ),
                              ),
                              _PolicyLink(
                                label: 'Privacy Policy',
                                onTap: () => _showPolicy('Privacy policy'),
                              ),
                              const Text(
                                '.',
                                style: TextStyle(
                                  color: MithilaColors.muted,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_showTermsError)
                    const Padding(
                      padding: EdgeInsets.only(left: 32, top: 3),
                      child: Text(
                        'Please agree before creating your account.',
                        style: TextStyle(color: Colors.redAccent, fontSize: 11),
                      ),
                    ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: 'Create my account',
                    icon: Icons.arrow_forward,
                    onPressed: _createAccount,
                  ),
                  const SizedBox(height: 11),
                  const Center(
                    child: Text(
                      'This preview stores no account information.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: MithilaColors.muted,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  const SizedBox(height: 7),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(
                      'Already part of the family?  Log in',
                      style: TextStyle(
                        color: MithilaColors.greenDark,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PolicyLink extends StatelessWidget {
  const _PolicyLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(3),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Text(
          label,
          style: const TextStyle(
            color: MithilaColors.green,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            decoration: TextDecoration.underline,
            decorationColor: MithilaColors.gold,
            decorationThickness: 1.5,
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: MithilaColors.greenDark,
        fontSize: 11,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
