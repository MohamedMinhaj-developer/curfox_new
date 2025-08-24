import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "MNG Local",
    appLogo: "mng_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'mng', apiUrl: ApiConfig.baseUrlLocal, envTenantPrefix: 'MNG_LOCAL');
  runApp(configuredApp);
}
