import 'package:flutter/material.dart';

class CustomSearchInput extends StatelessWidget {
  final List<String> dataList;
  final String? labelText;
  final String hintText;
  final ValueChanged<String> onItemSelected;

  const CustomSearchInput({
    super.key,
    required this.dataList,
    this.labelText,
    required this.onItemSelected,
    this.hintText = '',
  });

  @override
  Widget build(BuildContext context) {
    return Autocomplete<String>(
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text == '') {
          return const Iterable<String>.empty();
        }

        return dataList.where((String option) {
          return option.contains(textEditingValue.text);
        });
      },

      onSelected: (String selection) {
        if (selection.isNotEmpty && dataList.contains(selection)) {
          onItemSelected(selection);
        }
      },

      fieldViewBuilder:
          (context, textEditingController, focusNode, onFieldSubmitted) {
            return TextFormField(
              controller: textEditingController,
              focusNode: focusNode,
              onFieldSubmitted: (value) {
                if (value.isNotEmpty ) {
                  onFieldSubmitted();
                } else {
                  ScaffoldMessenger.of(context)
                    ..removeCurrentSnackBar()
                    ..showSnackBar(
                      const SnackBar(
                        content: Text("Please only import from the list"),
                      ),
                    );
                }
              },
              decoration: InputDecoration(
                labelText: labelText,
                hintText: hintText,
              ),

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'لطفاً یک مورد را انتخاب کنید';
                }

                if (!dataList.contains(value)) {
                  return 'لطفاً فقط از لیست پیشنهادی انتخاب کنید!';
                }
                return null;
              },
            );
          },
    );
  }
}
