import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'coustom_container.dart';

class CoustomTextFild extends StatefulWidget {
  final TextEditingController controller;
  final double? width;
  final double? height;
  final Color? containerColor;
  final bool? putPassword;
  final double? borderWidth;
  final Color? borderColor;
  final double? borderRadiusCircular;
  final Color? inputTextColor;
  final double? inputTextFontsize;
  final Widget? icon;
  final IconData? iCon;
  final BoxConstraints? boxConstraints;
  final Widget? hint;
  final String? hintvalue;
  final String? textValue;
  final Widget? lable;
  final EdgeInsetsGeometry? textfieldContentPading;
  final Gradient? gradient;
  final List<BoxShadow>? boxShadow;
  final bool onlydigit;
  const CoustomTextFild({
    super.key,
    required this.controller,
    this.width,
    this.height,
    this.containerColor,
    this.putPassword,
    this.borderWidth,
    this.borderColor,
    this.borderRadiusCircular,
    this.inputTextColor,
    this.inputTextFontsize,
    this.icon,
    this.iCon,
    this.boxConstraints,
    this.hint,
    this.hintvalue,
    this.textValue,
    this.lable,
    this.textfieldContentPading,
    this.gradient,
    this.boxShadow,
    this.onlydigit = false,
  });

  @override
  State<CoustomTextFild> createState() => _CoustomTextFildState();
}

class _CoustomTextFildState extends State<CoustomTextFild> {
  bool _obsCuretext = true;
  @override
  Widget build(BuildContext context) {
    return CoustomContainer(
      width: widget.width ?? 340,
      height: widget.height ?? 70,

      containerColor: widget.containerColor ?? Colors.white,
      border: Border.all(
        width: widget.borderWidth ?? 3,
        color: widget.borderColor ?? Colors.black,
      ),
      borderRadius: BorderRadius.circular(widget.borderRadiusCircular ?? 20),

      gradient: widget.gradient,
      boxShadow: widget.boxShadow,

      child: Center(
        child: TextFormField(
          inputFormatters: widget.onlydigit
              ? [FilteringTextInputFormatter.digitsOnly]
              : null,
          controller: widget.controller,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'please complete fields';
            }
            return null;
          },

          obscureText: (widget.putPassword == true) ? _obsCuretext : false,
          obscuringCharacter: "*",
          style: TextStyle(
            color: widget.inputTextColor ?? Colors.black,
            fontSize: widget.inputTextFontsize ?? 20,
            fontWeight: FontWeight.bold,
          ),
          decoration: InputDecoration(
            contentPadding:
                widget.textfieldContentPading ?? EdgeInsets.only(top: 5),

            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.blue.shade100, width: 3),
            ),
            label: (widget.textValue != null)
                ? Text(
                    widget.textValue ?? '',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  )
                : widget.lable,
            hint: (widget.hintvalue != null)
                ? Text(
                    widget.hintvalue ?? "",
                    style: TextStyle(color: Colors.blue, fontSize: 13),
                  )
                : widget.hint,

            errorStyle: TextStyle(height: 0.001, fontSize: 13),

            suffixIcon: (widget.putPassword == true)
                ? InkWell(
                    onTap: () {
                      _obsCuretext = !_obsCuretext;
                      setState(() {});
                    },

                    child: _obsCuretext == true
                        ? Icon(Icons.visibility)
                        : Icon(Icons.visibility_off),
                  )
                : null,

            prefixIcon:
                widget.icon ?? Icon(widget.iCon, color: Colors.black, size: 30),
            prefixIconConstraints:
                widget.boxConstraints ??
                BoxConstraints(minWidth: 10, minHeight: 90),
          ),
        ),
      ),
    );
  }
}
