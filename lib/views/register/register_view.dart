
import 'package:flutter/material.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  bool _hidePassword = true;
  bool _hideConfirmPassword = true;

  final Color purple = const Color(0xFF5420B8);
  final Color lightPurple = const Color(0xFFB879E5);

  Widget _buildTextField({
    required String hint,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: TextField(
        obscureText: obscureText,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
          prefixIcon: Icon(
            icon,
            color: Color(0xFF5420B8),
            size: 22,
          ),
          suffixIcon: suffixIcon,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(
              color: Color(0xFF963BFF),
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(
              color: Color(0xFF5420B8),
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              top: -88,
              left: 310,
              child: Container(
                width: 128,
                height: 128,
                decoration: const BoxDecoration(
                  color: Color(0xFF5420B8),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            Positioned(
              top: -47,
              left: 381,
              child: Container(
                width: 142,
                height: 142,
                decoration: const BoxDecoration(
                  color: Color(0xFFB879E5),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                20,
                35,
                20,
                120,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.chevron_left,
                          color: purple,
                          size: 24,
                        ),
                        Text(
                          'Back',
                          style: TextStyle(
                            color: purple,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 78),

                  Text(
                    'Sign Up',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: purple,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      height: 1.0,
                      letterSpacing: 0,
                    ),
                  ),

                  const SizedBox(height: 46),

                  _buildTextField(
                    hint: 'Full Name',
                    icon: Icons.person_outline,
                  ),

                  const SizedBox(height: 40),

                  _buildTextField(
                    hint: 'Email',
                    icon: Icons.mail_outline,
                  ),

                  const SizedBox(height: 40),

                  _buildTextField(
                    hint: 'Password',
                    icon: Icons.lock_outline,
                    obscureText: _hidePassword,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _hidePassword = !_hidePassword;
                        });
                      },
                      icon: Icon(
                        _hidePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 17,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  _buildTextField(
                    hint: 'Confirm Password',
                    icon: Icons.lock_outline,
                    obscureText: _hideConfirmPassword,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _hideConfirmPassword =
                          !_hideConfirmPassword;
                        });
                      },
                      icon: Icon(
                        _hideConfirmPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 17,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  const SizedBox(height: 62),

                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () {
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: lightPurple,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),


            Positioned(
              bottom: 35,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        color: purple,
                        fontSize: 12,
                      ),
                      children: const [
                        TextSpan(
                          text: 'Already have an account ? ',
                        ),
                        TextSpan(
                          text: 'Sign In',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
