import 'package:flutter/material.dart';

class BasicTextFormField extends StatefulWidget {
  final String initialValue;
  final String hintText;
  final bool obscureText;
  final IconData? prefixIcon;

  const BasicTextFormField({
    super.key,
    this.initialValue = "",
    this.hintText = "",
    this.obscureText = false,
    this.prefixIcon,
  });

  @override
  State<BasicTextFormField> createState() =>
      _BasicTextFormFieldState();
}

class _BasicTextFormFieldState
    extends State<BasicTextFormField> {

  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    const Color borderColor = Color(0xFF8A2BE2);
    const Color iconColor = Color(0xFF8A2BE2);

    return SizedBox(
      width: 390,
      height: 50,
      child: TextFormField(
        initialValue: widget.initialValue,
        obscureText: widget.obscureText && _isObscured,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: widget.hintText,

          hintStyle: const TextStyle(
            color: Color(0xFFBDBDBD),
            fontSize: 14,
          ),

          prefixIcon: widget.prefixIcon != null
              ? Icon(
            widget.prefixIcon,
            color: iconColor,
            size: 23,
          )
              : null,

          suffixIcon: widget.obscureText
              ? IconButton(
            icon: Icon(
              _isObscured
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: Colors.grey,
              size: 20,
            ),
            onPressed: () {
              setState(() {
                _isObscured = !_isObscured;
              });
            },
          )
              : null,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 0,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: borderColor,
              width: 1.5,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: borderColor,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
