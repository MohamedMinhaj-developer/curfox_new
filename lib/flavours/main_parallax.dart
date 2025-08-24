import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Parallax",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'parallax', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'PARALLAX');
  runApp(configuredApp);
}
