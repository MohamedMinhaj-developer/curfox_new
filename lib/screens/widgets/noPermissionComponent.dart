import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NoPermissionComponent extends StatelessWidget {
  const NoPermissionComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).orientation==Orientation.portrait?MediaQuery.of(context).size.width * 0.7:MediaQuery.of(context).size.width * 0.3,
              height: MediaQuery.of(context).orientation==Orientation.portrait?MediaQuery.of(context).size.width * 0.7:MediaQuery.of(context).size.width * 0.3,
              child: Lottie.asset(
                'assets/animations/lock.json',
                frameRate: FrameRate(20)
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20, 30, 20, 30),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 12, 28, 12),
                  child: Text(
                    'Insufficient Permissions',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

