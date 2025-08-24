import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EntryField extends StatelessWidget {
  const EntryField(
      {Key? key,
      required this.controller,
      required this.obscureText,
      this.icon,
      required this.label,
      required this.hint,
      this.borderRadius = 30,
      this.enableClear = false,
      this.readOnly = false,
      this.isDatePicker = false, this.maxLength = 5000})
      : super(key: key);
  final TextEditingController controller;
  final bool obscureText;
  final dynamic icon;
  final dynamic label;
  final String hint;
  final double borderRadius;
  final bool enableClear;
  final bool readOnly;
  final bool isDatePicker;
  final int maxLength;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        readOnly: readOnly,
        inputFormatters: [
          new LengthLimitingTextInputFormatter(maxLength),
        ],
        onTap: isDatePicker
            ? () async {
                await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2021),
                  lastDate: DateTime(3100),
                ).then((date) {
                  if (date != null) {
                    controller.text = date.toString().substring(0, 10);
                  }
                });
              }
            : null,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.fromLTRB(20, 10, 20, 10),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
            borderSide: const BorderSide(
              color: Colors.black54,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
            borderSide: const BorderSide(
              color: Colors.black54,
            ),
          ),
          prefixIcon: icon != null ? Icon(icon) : null,
          labelText: label != null ? label : '',
          hintText: hint,
          suffixIcon: enableClear
              ? GestureDetector(
                  onTap: () {
                    controller.clear();
                  },
                  child: Icon(Icons.clear),
                )
              : null,
        ),
      ),
    );
  }
}
