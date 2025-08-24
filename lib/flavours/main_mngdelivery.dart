import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "MNG Rider",
    appLogo: "mng_logo",
    child: MyApp(),
  );

  mainCommon(tenant : 'mngdelivery', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'MNG');
  runApp(configuredApp);
}
