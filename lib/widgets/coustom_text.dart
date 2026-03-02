import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CoustomText extends StatefulWidget {
  final TextEditingController? controller;
  final bool? isscore;
  final int? maxlength;
  final double? size;
  final bool? isfirst;
  final bool isclick;
  const CoustomText({
    super.key,
    required this.controller,
    this.isscore,
    this.maxlength,
    this.size,
    this.isfirst,
    this.isclick = true,
  });

  @override
  State<CoustomText> createState() => _CoustomTextState();
}

class _CoustomTextState extends State<CoustomText> {
  
  bool isEditing = false;
  @override
  Widget build(BuildContext context) {
    return (widget.isclick)
        ? InkWell(
            hoverColor: const Color.fromARGB(50, 16, 132, 209),
            onSecondaryTapDown: (details) {
              setState(() {
                isEditing = true;
              });
            },
            child: isEditing
                ? TextField(
                    controller: widget.controller,
                    autofocus: true,
                    style: const TextStyle(fontSize: 20),
                    maxLines: null,
                    keyboardType: TextInputType.text,
                    maxLength: widget.maxlength ?? 15,

                    inputFormatters: (widget.isscore ?? false)
                        ? [
                            FilteringTextInputFormatter.digitsOnly,
                            if (widget.isfirst ?? false)
                              TextInputFormatter.withFunction((
                                oldValue,
                                newValue,
                              ) {
                                if (newValue.text.isEmpty) {
                                  return newValue;
                                }

                                final value = int.tryParse(newValue.text);
                                if (value == null || value > 40) {
                                  return oldValue;
                                }

                                return newValue;
                              }),
                          ]
                        : null,

                    decoration: const InputDecoration(
                      hoverColor: Color.fromARGB(39, 9, 235, 103),
                      fillColor: Color.fromARGB(52, 232, 9, 9),
                      filled: true,
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.only(left: 10),
                    ),

                    onSubmitted: (value) {
                      setState(() {
                        if (value.isNotEmpty) {
                          isEditing = false;
                        } else {
                          ScaffoldMessenger.of(context)
                            ..removeCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                backgroundColor: Colors.black,
                                content: Text("Please enter a correct value"),
                              ),
                            );
                        }
                      });
                    },
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      widget.controller?.text ?? "",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: widget.size ?? 25,
                      ),
                    ),
                  ),
          )
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              widget.controller?.text ?? "",
              style: TextStyle(
                color: Colors.black,
                fontSize: widget.size ?? 25,
              ),
            ),
          );
  }
}
