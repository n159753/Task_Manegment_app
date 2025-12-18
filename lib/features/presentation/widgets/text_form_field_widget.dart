import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tasky/core/colors/colors.dart';

class TextFormFieldWidget extends StatefulWidget {
  final IconData? textfielicon;
  final bool isPassword;
  final TextEditingController controler;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String hintText;
  final String? errorText;
  final bool readOnly;
  final VoidCallback? onTap;
final bool  isDescription;


  const TextFormFieldWidget({
    super.key,
    this.textfielicon,
    this.isPassword = false,
    required this.controler,
    this.keyboardType,
    this.inputFormatters,
    required this.hintText,
    this.errorText,
    this.readOnly = false,
    this.onTap,
    this.isDescription=false,
  });

  @override
  State<TextFormFieldWidget> createState() => _TextFormFieldWidgetState();
}

class _TextFormFieldWidgetState extends State<TextFormFieldWidget> {
  bool obscureTextState = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height:widget.isDescription ? 144:56,
          width: 358,
          child: TextFormField(
           maxLines: widget.isDescription ? 5 :1,
           minLines: widget.isDescription ? 5 :1,
            controller: widget.controler,
            obscureText: widget.isPassword ? obscureTextState : false,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            readOnly: widget.readOnly,
            onTap: widget.onTap,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textColor,
              fontFamily: 'Poppins',
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.secondaryColor,
              errorText: widget.errorText,
              errorStyle: TextStyle(
                fontSize: 9,
                fontFamily: 'Poppins',
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
              hintText: widget.hintText,
              hintStyle: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                color: AppColors.textColor,
              ),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      iconSize: 20,
                      color: AppColors.textColor,
                      onPressed: () {
                        setState(() {
                          obscureTextState = !obscureTextState;
                        });
                      },
                      icon: obscureTextState
                          ? Icon(Icons.visibility_off_outlined)
                          : Icon(Icons.visibility_outlined),
                    )
                  : null,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.secondaryColor,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.secondaryColor,
                  width: 1.5,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.red, width: 2),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.red, width: 2),
              ),
            ),
            validator: (value) {
              if (value!.trim().isEmpty) {
                return "${widget.hintText} can't be empty";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
