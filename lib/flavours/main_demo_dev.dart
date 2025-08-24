import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Demo Dev",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'demo', apiUrl: ApiConfig.baseUrlQA, envTenantPrefix: 'DEMO_DEV');
  runApp(configuredApp);
}
