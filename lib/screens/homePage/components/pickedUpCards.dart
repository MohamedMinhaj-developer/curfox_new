import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';

class PickedupCardWidget extends StatefulWidget {
  final String title;
  final String amount;


  const PickedupCardWidget({
    required this.title,
    required this.amount,
  });

  @override
  _PickedupCardWidgetState createState() => _PickedupCardWidgetState();
}

class _PickedupCardWidgetState extends State<PickedupCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width/2.3,
      margin: EdgeInsets.symmetric(horizontal: 5, vertical: 20),
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 5),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color:  AppColors.primary,
        borderRadius: BorderRadius.all(Radius.circular(15)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            blurRadius: 12,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
            child: Text(
              widget.amount,
              style: TextStyle(
                  color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800),
            ),
          ),
       
        ],
      ),
    );
  }
}
