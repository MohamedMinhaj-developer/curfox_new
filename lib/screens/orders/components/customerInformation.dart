import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/models/data/order.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerInformation extends StatelessWidget {
  const CustomerInformation({Key? key, required this.order}) : super(key: key);
  final Order? order;

  Widget buildInfoRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: title == "Phone Number" ? AppColors.primary : Colors.black),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    String statusKey = order!.status.key!;
    bool isPickup = statusKey == 'key_5';
    return Column(
      children: [
        Text(
          order!.waybillNo,
          style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.w900),
        ),
        SizedBox(height: 15),
        buildInfoRow("Date", order!.updatedAt.substring(0, 10)),
        SizedBox(height: 5),
        isPickup? 
        Column(
          children: [
            buildInfoRow("Merchant Name", order!.merchant!.name),
            SizedBox(height: 5),
            buildInfoRow("Pickup \nAddress", order!.merchant!.address),
            SizedBox(height: 5),
            GestureDetector(
              onTap: () {
                launch("tel://${order!.merchant!.phone}");
              },
              child: buildInfoRow("Phone Number", order!.merchant!.phone),
            ),
            SizedBox(height: 5),
            buildInfoRow("City", order!.merchant!.city),
            SizedBox(height: 5),
          ],
        )
        : Column(
          children: [
            buildInfoRow("Customer Name", order!.customerName),
            SizedBox(height: 5),
            buildInfoRow("Delivery \nAddress", order!.customerAddress),
            SizedBox(height: 5),
            GestureDetector(
              onTap: () {
                launch("tel://${order!.customerPhone}");
              },
              child: buildInfoRow("Phone Number", order!.customerPhone),
            ),
            SizedBox(height: 5),
            buildInfoRow("City", order!.city!.name),
            SizedBox(height: 5),
            buildInfoRow("Order COD Value", 'Rs. ${order!.cod.toString()}'),
            SizedBox(height: 5),
          ],
        ),
      ],
    );
  }
}
