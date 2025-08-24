import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';

class ReadByList extends StatefulWidget {
  const ReadByList({Key? key, required this.readByList}) : super(key: key);
  final List<dynamic> readByList;

  @override
  _ReadByListState createState() => _ReadByListState();
}

class _ReadByListState extends State<ReadByList> {
  Widget buildUserRow(dynamic readByInfo) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey,
            width: 1,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.primary,
              child: Text(
                readByInfo['user_type'].contains('Merchant') ? 'M' : 'S',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${readByInfo['user']['first_name']} ${readByInfo['user']['last_name']}',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 15),
                ),
                Text(
                  readByInfo['user']['email'],
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.fromLTRB(20, 0, 20, 0),
      content: Container(
        height: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.height*0.6 : MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              AppColors.blue['bgGradient']!,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(10.0),
          ),
        ),
        child: Column(
          children: [
            Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.fromLTRB(15, 5, 15, 5),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.0),
                  topRight: Radius.circular(10.0),
                ),
              ),
              child: Center(
                child: Text(
                  'Read By',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                child: ListView.builder(
                  itemCount: widget.readByList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return buildUserRow(widget.readByList[index]);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
