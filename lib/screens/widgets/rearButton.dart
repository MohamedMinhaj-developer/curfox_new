import 'package:flutter/material.dart';

class RearButton extends StatelessWidget {
  const RearButton({Key? key, required this.text, required this.color, required this.onPressed, this.height = 60}) : super(key: key);
  final String text;
  final Color color;
  final Function onPressed;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onPressed();
      },
      child: Container(
        height: height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: color,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 5,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 20,
              color: Color(0xFFf0f0f0),
              fontFamily: 'OpenSans',
              fontWeight: FontWeight.w600,
              shadows: <Shadow>[
                Shadow(
                  offset: Offset(0, 0),
                  blurRadius: 15.0,
                  color: Colors.black38,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
