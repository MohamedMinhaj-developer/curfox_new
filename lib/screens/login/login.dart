import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/models/data/setting/businessSetting.dart';
import 'package:curfox/infrastructure/models/data/setting/orderSetting.dart';
import 'package:curfox/infrastructure/services/authService.dart';
import 'package:curfox/infrastructure/services/settingService.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/entryField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class Login extends StatefulWidget {
  @override
  _LoginDemoState createState() => _LoginDemoState();
}

class _LoginDemoState extends State<Login> {
  var progress;
  TextEditingController _emailController = new TextEditingController();
  TextEditingController _passwordController = new TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var config = AppConfig.of(context);
    return ProgressHUD(
      child: Builder(
        builder: (context) {
          progress = ProgressHUD.of(context);
          return Scaffold(
            backgroundColor: Colors.white,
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
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top: 30.0),
                        child: Center(
                          child: Container(child: Image.asset('assets/images/${config!.appLogo}.png', width: 300, height: 300, fit: BoxFit.fill)),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.blue['bgGradient']!,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(spreadRadius: 0, color: Colors.black.withOpacity(0.02), blurRadius: 3),
                              BoxShadow(spreadRadius: 2, color: Colors.black.withOpacity(0.03), blurRadius: 12),
                              BoxShadow(spreadRadius: 0, color: Colors.black.withOpacity(0.08), blurRadius: 12, offset: Offset(0,12)),
                            ],
                          ),
                          child: Column(
                            children: [
                              SizedBox(height: 40),
                              EntryField(controller: _emailController, obscureText: false, label: 'Email', hint: 'Enter valid email', icon: Icons.person),
                              SizedBox(height: 20),
                              EntryField(controller: _passwordController, obscureText: true, label: 'Password', hint: 'Enter correct password', icon: Icons.lock),
                              SizedBox(height: 30),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(60,0,60,0),
                                child: Container(
                                  height: 45,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.3),
                                        blurRadius: 7,
                                        offset: Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: TextButton(
                                    onPressed: () async {
                                      if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
                                        await showCoolAlert(context, false, 'Please fill all fields');
                                      } else {
                                        progress.show();
                                        String? authenticationMessage = await AuthService.login(_emailController.text, _passwordController.text);
                                        progress.dismiss();
                                        if (authenticationMessage == "Success") {
                                          StateHelpers.businessSettings = BusinessSetting.fromJson(await SettingService.fetchBusinessSettingDetails());
                                          StateHelpers.orderSettings = OrderSetting.fromJson(await SettingService.fetchOrderSetting());
                                          Navigator.pushReplacement(context, new MaterialPageRoute(builder: (context) => HomePage()));
                                        } else {
                                          await showCoolAlert(context, false, authenticationMessage!);
                                        }
                                      }
                                    },
                                    child: Text(
                                      'Login',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 21,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'OpenSans',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
