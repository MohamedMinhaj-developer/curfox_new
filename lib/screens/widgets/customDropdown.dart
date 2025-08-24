import 'package:flutter/material.dart';

class CustomDropdown extends StatefulWidget {
  const CustomDropdown({Key? key, required this.selectedValue, required this.itemList, required this.hint, required this.onChanged, this.borderRadius = 10}) : super(key: key);
  final dynamic selectedValue;
  final List<DropdownMenuItem<String>>? itemList;
  final String hint;
  final dynamic onChanged;
  final double borderRadius;

  @override
  _CustomDropdownState createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      width: MediaQuery.of(context).size.width * 0.65,
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(width: 1),
        borderRadius: BorderRadius.all(Radius.circular(widget.borderRadius)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          dropdownColor: Colors.white,
          value: widget.selectedValue,
          items: widget.itemList,
          onChanged: widget.onChanged,
          hint: Text(widget.hint),
          disabledHint: Text("Disabled"),
          elevation: 0,
          style: TextStyle(color: Colors.black, fontSize: 16),
          icon: Icon(Icons.arrow_drop_down_circle),
        ),
      ),
    );
  }
}