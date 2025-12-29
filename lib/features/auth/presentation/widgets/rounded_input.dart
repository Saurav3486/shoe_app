import 'package:flutter/material.dart';

class RoundedInput extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final TextInputType? keyboardType;

  /// validator support (TextFormField validator)
  final String? Function(String?)? validator;

  /// optional focus node
  final FocusNode? focusNode;

  const RoundedInput({
    Key? key,
    required this.controller,
    required this.hintText,
    this.isPassword = false,
    this.keyboardType,
    this.validator,
    this.focusNode,
  }) : super(key: key);

  @override
  State<RoundedInput> createState() => _RoundedInputState();
}

class _RoundedInputState extends State<RoundedInput> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final fillColor = brightness == Brightness.light
        ? Colors.white
        : const Color(0xFF1A1F24);
    final hintColor = brightness == Brightness.light
        ? Colors.black38
        : Colors.white54;
    final textColor = brightness == Brightness.light
        ? Colors.black87
        : Colors.white;

    // border styles
    final OutlineInputBorder baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(26),
      borderSide: const BorderSide(color: Colors.transparent, width: 0),
    );
    final OutlineInputBorder errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(26),
      borderSide: BorderSide(color: Colors.red.shade700, width: 1.4),
    );
    final OutlineInputBorder focusedErrorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(26),
      borderSide: BorderSide(color: Colors.redAccent.shade700, width: 1.6),
    );

    return Container(
      decoration: BoxDecoration(
        // keep background fill, but the TextFormField will paint the border for errors
        color: fillColor,
        borderRadius: BorderRadius.circular(26),
      ),
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        focusNode: widget.focusNode,
        obscureText: widget.isPassword ? _obscured : false,
        keyboardType: widget.keyboardType,
        style: TextStyle(color: textColor, fontSize: 15),
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(color: hintColor, fontSize: 15),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 20,
          ),
          filled: true,
          fillColor: fillColor,
          // normal: no visible border
          border: baseBorder,
          enabledBorder: baseBorder,
          focusedBorder: baseBorder,
          // error borders:
          errorBorder: errorBorder,
          focusedErrorBorder: focusedErrorBorder,
          // preserves the rounded look while allowing an error outline to appear
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    _obscured ? Icons.visibility_off : Icons.visibility,
                    color: brightness == Brightness.light
                        ? Colors.black45
                        : Colors.white70,
                  ),
                  onPressed: () {
                    setState(() => _obscured = !_obscured);
                  },
                )
              : null,
        ),
      ),
    );
  }
}
