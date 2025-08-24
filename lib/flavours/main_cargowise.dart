import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Cargowise",
    appLogo: "cargowise_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'cargowise_int', apiUrl: ApiConfig.baseUrlCargowise, envTenantPrefix: 'CARGOWISE');
  runApp(configuredApp);
}
