import 'package:curfox/infrastructure/services/authService.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class PasswordResetScreen extends StatefulWidget {
  const PasswordResetScreen({Key? key}) : super(key: key);

  @override
  _PasswordResetScreenState createState() => _PasswordResetScreenState();
}

class _PasswordResetScreenState extends State<PasswordResetScreen> {
  var progress;
  late bool _passwordVisibleOld = false;
  late bool _passwordVisible = false;
  late bool _passwordVisibleConfirm = false;

  late String passwordOld, password, passwordConfirm;
  bool isLoading = false;

  TextEditingController _passwordControllerOld = new TextEditingController();
  TextEditingController _passwordController = new TextEditingController();
  TextEditingController _passwordControllerConfirm = new TextEditingController();
  late ScaffoldMessengerState scaffoldMessenger;

  @override
  void initState() {
    super.initState();
    _passwordVisibleOld = false;
    _passwordVisible = false;
    _passwordVisibleConfirm = false;
  }

  @override
  void dispose() {
    _passwordControllerOld.dispose();
    _passwordController.dispose();
    _passwordControllerConfirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProgressHUD(child: Builder(
      builder: (context) {
        progress = ProgressHUD.of(context);
        return Scaffold(
          appBar: AppBar(
            title: Text("Reset Password"),
          ),
          body: Center(
            child: SingleChildScrollView(
                child: Column(children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(left: 50.0, right: 50.0, top: 70, bottom: 0),
                child: TextField(
                  controller: _passwordControllerOld,
                  onSubmitted: (val) {
                    passwordOld = val;
                  },
                  obscureText: !_passwordVisibleOld,
                  decoration: InputDecoration(
                      enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(17.0)),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                        ),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(17.0)),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                        ),
                      ),
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          // Based on passwordVisible state choose the icon
                          _passwordVisibleOld ? Icons.visibility : Icons.visibility_off,
                          color: Theme.of(context).primaryColorDark,
                        ),
                        onPressed: () {
                          // Update the state i.e. toogle the state of passwordVisible variable
                          setState(() {
                            _passwordVisibleOld = !_passwordVisibleOld;
                          });
                        },
                      ),
                      labelText: 'Password',
                      hintText: 'Enter correct password'),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 50.0, right: 50.0, top: 30, bottom: 0),
                child: TextField(
                  controller: _passwordController,
                  onSubmitted: (val) {
                    password = val;
                  },
                  obscureText: !_passwordVisible,
                  decoration: InputDecoration(
                      enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(17.0)),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                        ),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(17.0)),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                        ),
                      ),
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _passwordVisible ? Icons.visibility : Icons.visibility_off,
                          color: Theme.of(context).primaryColorDark,
                        ),
                        onPressed: () {
                          setState(() {
                            _passwordVisible = !_passwordVisible;
                          });
                        },
                      ),
                      labelText: 'Password',
                      hintText: 'Enter correct password'),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 50.0, right: 50.0, top: 30, bottom: 0),
                child: TextField(
                  controller: _passwordControllerConfirm,
                  onSubmitted: (val) {
                    passwordConfirm = val;
                  },
                  obscureText: _passwordVisibleConfirm,
                  decoration: InputDecoration(
                      enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(17.0)),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                        ),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(17.0)),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                        ),
                      ),
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _passwordVisibleConfirm ? Icons.visibility : Icons.visibility_off,
                          color: Theme.of(context).primaryColorDark,
                        ),
                        onPressed: () {
                          setState(() {
                            _passwordVisibleConfirm = !_passwordVisibleConfirm;
                          });
                        },
                      ),
                      labelText: 'Password',
                      hintText: 'Enter correct password'),
                ),
              ),
              SizedBox(
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Container(
                  height: 50,
                  width: 200,
                  decoration: BoxDecoration(color: Color(0xFF1E73BE), borderRadius: BorderRadius.circular(30)),
                  child: TextButton(
                    onPressed: () async {
                      if (_passwordControllerOld.text.isEmpty || _passwordController.text.isEmpty || _passwordControllerConfirm.text.isEmpty) {
                        await showCoolAlert(context, false, 'Please fill all fields');
                      }
                      progress.show();
                      String? message = await AuthService.resetPassword(_passwordControllerOld.text, _passwordController.text, _passwordControllerConfirm.text);
                      progress.dismiss();
                      if (message == 'Success') {
                        await showCoolAlert(context, true, 'Password Updated Successfully');
                      } else {
                        await showCoolAlert(context, false, message!);
                      }
                    },
                    child: Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'OpenSans',
                      ),
                    ),
                  ),
                ),
              ),
            ])),
          ),
        );
      },
    ));
  }
}
