import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';

class SettingButton extends StatefulWidget {
  const SettingButton({Key? key, required this.title, required this.onClick}) : super(key: key);
  final String title;
  final void Function() onClick;

  @override
  _SettingButtonState createState() => _SettingButtonState();
}

class _SettingButtonState extends State<SettingButton> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          widget.title,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 18),
        ),
        Spacer(),
        ElevatedButton(
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(AppColors.primary),
          ),
          onPressed: widget.onClick,
          child: Icon(
            Icons.chevron_right,
            size: 28,
          ),
        )
      ],
    );
  }
}
