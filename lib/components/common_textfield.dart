import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/appTheme/appColors.dart';

class CommonTextField extends StatelessWidget {
  final String? hintText;
  final bool isObscure;
  final bool isPadding;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final int? maxLines;
  final IconData? prefixIconName;
  final IconData? suffixIconName;
  final bool isSuffixVisible;
  final VoidCallback? changeVisibilityStatus;
  final ValueChanged? onChanged;
  final bool isEnabled;
  final bool isExpands;
  final bool isPassword;
  final bool isReadOnly;
  final VoidCallback? onTap;
  final bool outLinedBorder;
  final String? labelText;

  const CommonTextField({
    super.key,
    this.hintText,
    this.controller,
    this.keyboardType,
    this.maxLines,
    this.prefixIconName,
    this.suffixIconName,
    this.isObscure = false,
    this.isSuffixVisible = false,
    this.changeVisibilityStatus,
    this.isPadding = false,
    this.onChanged,
    this.isEnabled = true,
    this.isExpands = true,
    this.isPassword = true,
    this.isReadOnly = false,
    this.onTap,
    this.outLinedBorder = true,
    this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: GoogleFonts.poppins(
        fontSize: 15,
        letterSpacing: 0,
        color: contentTextColor,
      ),
      enabled: isEnabled,
      onChanged: onChanged,
      obscureText: isObscure,
      readOnly: isReadOnly,
      onTap: onTap,
      keyboardType: keyboardType ?? TextInputType.text,
      controller: controller,
      textAlignVertical: TextAlignVertical.top,
      maxLines: maxLines,
      decoration: InputDecoration(
        contentPadding: isPadding
            ? const EdgeInsets.symmetric(horizontal: 25, vertical: 15)
            : const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        border: InputBorder.none,
        labelText: labelText,
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(
          // fontStyle: FontStyle.italic,
          fontSize: 13,
          letterSpacing: 0,
          color: boxShadowColor,
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 20, maxWidth: 50),
        prefixIcon: prefixIconName != null
            ? Padding(
                padding: const EdgeInsets.only(left: 15, right: 5.0),
                child: Icon(prefixIconName, color: boxShadowColor),
              )
            : null,
        suffixIcon: suffixIconName != null
            ? isPassword
                ? IconButton(
                    icon: Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10.0),
                      child: Icon(
                        isSuffixVisible
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: boxShadowColor,
                      ),
                    ),
                    onPressed: changeVisibilityStatus,
                  )
                : Icon(
                    suffixIconName,
                    color: boxShadowColor,
                  )
            : null,
        // Show icon only if provided
        disabledBorder: outLinedBorder
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: boxShadowColor,
                  width: 1,
                ),
              )
            : UnderlineInputBorder(),
        enabledBorder: outLinedBorder
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: boxShadowColor,
                  width: 1,
                ),
              )
            : UnderlineInputBorder(),
        focusedBorder: outLinedBorder
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: themeColor,
                  width: 1,
                ),
              )
            : UnderlineInputBorder(),
      ),
    );
  }
}
