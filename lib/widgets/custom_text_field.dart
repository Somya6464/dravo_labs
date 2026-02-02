import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/font_family.dart';

class CustomTextField extends StatelessWidget {
  final String hint;
  final Image? prefixIcon;
  final IconButton? suffixIcon;
  final bool isPassword;
  final bool obscureText;
  final TextInputType? inputType;
  final double? padding;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final TextEditingController? textEditingController;
  final int maxLines;
  final TextAlign textAlign;
  final FocusNode? focusNode;
  final int maxLength;
  final bool allowSpacing;

  const CustomTextField({super.key,
    required this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.obscureText = false,
    this.inputType,
    this.padding,
    this.validator,
    this.onSaved,
    this.textEditingController,
    this.maxLines = 1, this.textAlign = TextAlign
        .start, this.focusNode, this.maxLength = 40,  this.allowSpacing = true});

  TextCapitalization _capitalization(){
    if(inputType != TextInputType.emailAddress){
      return TextCapitalization.sentences;
    }else {
      return TextCapitalization.none;
    }
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(padding ?? 0),
      child: TextFormField(
        focusNode: focusNode,
        textAlign: textAlign,
        controller: textEditingController,
        maxLines: maxLines,
        textCapitalization: _capitalization(),
        maxLength: maxLength,
        obscureText: obscureText,
        keyboardType: inputType ?? TextInputType.text,
        inputFormatters: allowSpacing ? [
          FilteringTextInputFormatter.deny(
            RegExp(r'^\s'),
          ),
        ] : [
          FilteringTextInputFormatter.deny(RegExp(r'\s')),
          FilteringTextInputFormatter.deny(
            RegExp(r'^\s'),
          ),
        ],
        style: TextStyle(
            color: textColor, fontSize: 16, fontFamily: FontFamily.openSans),
        decoration: InputDecoration(
          fillColor: Colors.white,
          hintText: hint,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          counterText: '',
          filled: true,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none),
          hintStyle: TextStyle(
              color: hintColor, fontSize: 16, fontFamily: FontFamily.openSans),
        ),
        textAlignVertical: TextAlignVertical.center,
        validator: validator,
        onSaved: onSaved,
      ),
    );
  }
}
