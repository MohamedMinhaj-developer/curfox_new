import 'dart:convert';
import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/login/login.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/warehouses/warehouseList.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class Profile extends StatefulWidget {
  const Profile({Key? key}) : super(key: key);
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Map<String, dynamic> userDataMap = {};
  late String version = '3.0.3';
  late String buildNumber = '1.0.0+1';

  @override
  void initState() {
    super.initState();
    getProfileData();
  }

  getProfileData() async {
    String? userData = await CacheService.getUserData();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version = packageInfo.version;
    buildNumber = packageInfo.buildNumber;
    setState(() {
      userDataMap = jsonDecode(userData!);
    });
  }

  @override
  Widget build(BuildContext context) {
    var config = AppConfig.of(context);
    return Scaffold(
      appBar: customAppbar(context, title: "PROFILE", showHomeIcon: false,
          onBackPressed: () {
        Navigator.of(context).pop();
      }),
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
              children: [
                SizedBox(height: 30),
                Icon(
                  Icons.account_circle_rounded,
                  size: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.3 : MediaQuery.of(context).size.width * 0.15,
                  color: Colors.black.withOpacity(0.75),
                ),
                SizedBox(height: 10),
                Text(userDataMap['first_name'] ?? '', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
                SizedBox(height: 8),
                Container(
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 7,
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  padding: EdgeInsets.all(30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.all(Radius.circular(200)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Text(config!.appDisplayName, style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
                SizedBox(height: 2),
                Text("Version $version | Build $buildNumber", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                SizedBox(height: 35),
                dataView("Name", "${userDataMap['first_name'] ?? ''} ${userDataMap['last_name'] ?? ''} "),
                dataView("Email", userDataMap['email'] ?? ''),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_) => WarehouseList()));
                  },
                  child: dataView("Warehouses", "${userDataMap['assigned_warehouse_count'] ?? '0'} warehouses", valueColor: AppColors.primary),
                ),
                SizedBox(height: 40),
                GestureDetector(
                  onTap: () async {
                    await CacheService.clearPref();
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Login()));
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.5,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.75),
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.logout,
                          size: 30,
                          color: Colors.white,
                        ),
                        SizedBox(height: 55, width: 20),
                        Text("Logout", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row dataView(String title, String value, {Color valueColor = Colors.black}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: MediaQuery.of(context).size.width / 2.7,
          height: 50,
          margin: EdgeInsets.fromLTRB(MediaQuery.of(context).size.width * 0.05, 10, 15, 10),
          padding: EdgeInsets.all(1),
          child: Text(
            title,
            style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800),
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.all(Radius.circular(10)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.all(18),
            margin: EdgeInsets.fromLTRB(0, 10, MediaQuery.of(context).size.width * 0.05, 10),
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: valueColor),
            ),
          ),
        ),
      ],
    );
  }
}
