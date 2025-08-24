import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "RedBox Trial",
    appLogo: "redbox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'redboxtrial', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'REDBOX');
  runApp(configuredApp);
}
