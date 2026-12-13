import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../widgets/widgets.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Colors sampled from the design
  static const Color maroon = Color(0xFF82110F);
  static const Color cream = Color(0xFFF9F7F3);
  static const Color darkText = Color(0xFF2B2B2B);
  static const Color greyText = Color(0xFF8A8A8A);
  static const Color border = Color(0xFFE6E2DB);

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscure = true;
  String? _selectedBarangay;

  // Starter list. Dasmariñas has many more barangays, so add the rest here.
  final List<String> _barangays = [
    'Barangay Burol I',
    'Barangay Burol II',
    'Barangay Burol III',
    'Barangay Langkaan I',
    'Barangay Langkaan II',
    'Barangay Paliparan I',
    'Barangay Paliparan II',
    'Barangay Paliparan III',
    'Barangay Salawag',
    'Barangay Salitran I',
    'Barangay Salitran II',
    'Barangay Salitran III',
    'Barangay Salitran IV',
    'Barangay Sampaloc I',
    'Barangay Sampaloc II',
    'Barangay San Agustin I',
    'Barangay San Agustin II',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Label above each field
  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 2),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: darkText,
        ),
      ),
    );
  }

  // Shared look for all inputs (cream so they stand out inside the white card)
  BoxDecoration get _boxDecoration => BoxDecoration(
    color: cream,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: border),
  );

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
    TextInputType? keyboardType,
    List<TextInputFormatter>? formatters,
  }) {
    return Container(
      height: 46,
      decoration: _boxDecoration,
      child: TextField(
        controller: controller,
        obscureText: obscure,
        keyboardType: keyboardType,
        inputFormatters: formatters,
        style: const TextStyle(fontSize: 14, color: darkText),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 14, color: greyText),
          prefixIcon: Icon(icon, size: 20, color: darkText),
          suffixIcon: suffix,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 13),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 90),

              // ---------- HEADER ----------
              const Padding(
                padding: EdgeInsets.only(left: 5),
                child: Text(
                  'Hello, Welcome!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: darkText,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: [
                    const Text(
                      'Register to',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: darkText,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Image.asset(
                      'assets/images/iulat_logo_maroon.png',
                      height: 36,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // ---------- REGISTER CARD ----------
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Full name
                    _label('Full Name'),
                    _inputField(
                      controller: _nameController,
                      hint: 'Full Name',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.name,
                    ),
                    const SizedBox(height: 18),

                    // Email
                    _label('Email'),
                    _inputField(
                      controller: _emailController,
                      hint: 'Email Address',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 18),

                    // Barangay dropdown
                    _label('Barangay in Dasmariñas'),
                    Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: _boxDecoration,
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedBarangay,
                          isExpanded: true,
                          hint: const Text(
                            'Select your barangay',
                            style: TextStyle(fontSize: 14, color: greyText),
                          ),
                          icon: const Icon(
                            Icons.keyboard_arrow_down,
                            size: 22,
                            color: darkText,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          dropdownColor: Colors.white,
                          style: const TextStyle(
                            fontSize: 14,
                            color: darkText,
                          ),
                          items: _barangays
                              .map(
                                (b) => DropdownMenuItem(
                                  value: b,
                                  child: Text(b),
                                ),
                              )
                              .toList(),
                          onChanged: (value) =>
                              setState(() => _selectedBarangay = value),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Mobile number
                    _label('Mobile Number'),
                    _inputField(
                      controller: _mobileController,
                      hint: 'Mobile Number',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      formatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(11),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Password
                    _label('Create Password'),
                    _inputField(
                      controller: _passwordController,
                      hint: 'At least 8 characters',
                      icon: Icons.lock_outline,
                      obscure: _obscure,
                      suffix: IconButton(
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 20,
                          color: greyText,
                        ),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Create account button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => HomeScreen(
                                fullName: _nameController.text.trim().isEmpty
                                    ? 'Juan Dela Cruz'
                                    : _nameController.text.trim(),
                                barangay:
                                    _selectedBarangay ?? 'Barangay Salitran II',
                              ),
                            ),
                            (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: maroon,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Create Resident Account',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------- SIGN IN LINK ----------
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  child: const Text.rich(
                    TextSpan(
                      text: 'Already have an account? ',
                      style: TextStyle(fontSize: 12, color: greyText),
                      children: [
                        TextSpan(
                          text: 'Sign In',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: maroon,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // ---------- SECURED NOTE ----------
              const Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.verified_user_outlined, size: 14, color: maroon),
                    SizedBox(width: 6),
                    Text(
                      'Secured for City of Dasmariñas Residents',
                      style: TextStyle(fontSize: 11, color: greyText),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}