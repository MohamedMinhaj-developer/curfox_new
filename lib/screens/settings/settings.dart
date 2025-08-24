import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/settings/components/SettingButton.dart';
import 'package:curfox/screens/settings/components/header.dart';
import 'package:curfox/screens/settings/components/settingSwitch.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/customCard.dart';
import 'package:curfox/screens/widgets/rearButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:page_transition/page_transition.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  _SettingsState createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  dynamic progress;
  Map<String, dynamic> appSettings = {};

  @override
  void initState() {
    super.initState();
    appSettings = Map.from(StateHelpers.appSettings);
  }

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(type: PageTransitionType.leftToRight, duration: Duration(milliseconds: 250), curve: Curves.ease, child: HomePage()),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: ProgressHUD(
        child: Builder(
          builder: (context) {
            progress = ProgressHUD.of(context);
            return Scaffold(
              appBar: customAppbar(context, title: 'Settings', onBackPressed: _onBackPressed, showHomeIcon: false),
              body: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white,
                      AppColors.blue['bgGradient']!,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          Header(title: 'General', icon: Icons.app_settings_alt),
                          CustomCard(
                            padding: EdgeInsets.fromLTRB(30, 20, 15, 10),
                            child: SettingSwitch(
                              title: 'Vibration',
                              settingKey: 'vibration',
                              onChanged: (value) {
                                setState(() {
                                  appSettings['vibration'] = value;
                                });
                              },
                              appSettings: appSettings,
                            ),
                          ),
                          CustomCard(
                            padding: EdgeInsets.fromLTRB(30, 20, 15, 10),
                            child: SettingSwitch(
                              title: 'Notifications',
                              settingKey: 'notifications',
                              onChanged: (value) {
                                setState(() {
                                  appSettings['notifications'] = value;
                                });
                              },
                              appSettings: appSettings,
                            ),
                          ),
                          Header(title: 'Orders', icon: Icons.local_shipping),
                          CustomCard(
                            padding: EdgeInsets.fromLTRB(30, 20, 15, 10),
                            child: SettingSwitch(
                              title: 'Rider Order Sort',
                              settingKey: 'rider_order_sort',
                              onChanged: (value) {
                                setState(() {
                                  appSettings['rider_order_sort'] = value;
                                });
                              },
                              appSettings: appSettings,
                            ),
                          ),
                          CustomCard(
                            padding: EdgeInsets.fromLTRB(30, 20, 15, 10),
                            child: SettingButton(
                              title: 'Reset Rider Sort Index',
                              onClick: () async {
                                String? res = await OrderService.resetRiderSortIndex();
                                if (res == 'Success')
                                  await showCoolAlert(context, true, "Rider sort index reset successfully");
                                else
                                  await showCoolAlert(context, false, res!);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    RearButton(
                        text: "Update",
                        color: AppColors.primary,
                        onPressed: () async {
                          StateHelpers.appSettings = appSettings;
                          await CacheService.savePref('appSettings', jsonEncode(appSettings));
                          await showCoolAlert(context, true, "Settings updated successfully");
                        })
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
