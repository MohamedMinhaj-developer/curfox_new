import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "RedMail",
    appLogo: "redmail_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'redmail', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'REDMAIL');
  runApp(configuredApp);
}
