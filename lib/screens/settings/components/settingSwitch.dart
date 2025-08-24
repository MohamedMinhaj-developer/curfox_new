import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';

class SettingSwitch extends StatefulWidget {
  const SettingSwitch({Key? key, required this.title, required this.settingKey, required this.onChanged, required this.appSettings}) : super(key: key);
  final String title;
  final String settingKey;
  final Function(bool) onChanged;
  final dynamic appSettings;

  @override
  _SettingSwitchState createState() => _SettingSwitchState();
}

class _SettingSwitchState extends State<SettingSwitch> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          widget.title,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 18),
        ),
        Spacer(),
        Switch(
          onChanged: widget.onChanged,
          value: widget.appSettings[widget.settingKey] ?? true,
          activeColor: AppColors.primary,
          activeTrackColor: AppColors.primary.withOpacity(0.7),
          inactiveThumbColor: AppColors.gray['darker']!.withOpacity(0.8),
          inactiveTrackColor: AppColors.gray['dark']!.withOpacity(0.7),
        )
      ],
    );
  }
}
