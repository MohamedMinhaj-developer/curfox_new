import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/orders/components/layout.dart';
import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:signature/signature.dart';
import 'package:path_provider/path_provider.dart';

class OrderDelivery extends StatefulWidget {
  const OrderDelivery({Key? key, required this.waybillNos, required this.refresh, required this.deliveryKey}) : super(key: key);
  final List<String> waybillNos;
  final Function refresh;
  final String deliveryKey;

  @override
  _OrderDeliveryState createState() => _OrderDeliveryState();
}

class _OrderDeliveryState extends State<OrderDelivery> {
  dynamic progress;
  TextEditingController _nameController = new TextEditingController();
  TextEditingController _idController = new TextEditingController();
  TextEditingController _weightController = new TextEditingController();
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 1,
    penColor: Colors.red,
    exportBackgroundColor: Colors.blue,
    onDrawStart: () => print('onDrawStart called!'),
    onDrawEnd: () => print('onDrawEnd called!'),
  );

  Future<File> writeToFile(Uint8List? byteList) async {
    Directory tempDir = await getTemporaryDirectory();
    String tempPath = tempDir.path;
    var filePath = tempPath + '/file_01.png';
    File file = await File(filePath).writeAsBytes(byteList!);
    return file;
  }

  Widget buildTextField(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.fromLTRB(20, 5, 20, 5),
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
            borderSide: const BorderSide(
              color: Colors.grey,
            ),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
            borderSide: const BorderSide(
              color: Colors.grey,
            ),
          ),
          hintText: hint),
    );
  }

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => print('Value changed'));
  }

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _idController.dispose();
    _weightController.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProgressHUD(
      child: Builder(builder: (context) {
        progress = ProgressHUD.of(context);
        return OrderDetailLayout(
          appBarTitle: "DELIVERY",
          imgFromTop: widget.deliveryKey == 'key_7' ? 700: 590,
          onBackPressed: () {
            Navigator.of(context).pop();
          },
          child: Container(
            height: widget.deliveryKey == 'key_7' ? 700: 590,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Receiver Name", style: TextStyle(color: Colors.black, fontSize: 19, fontWeight: FontWeight.w900)),
                SizedBox(height: 20),
                buildTextField('Enter the name', _nameController),
                SizedBox(height: 20),
                Text("Receiver ID", style: TextStyle(color: Colors.black, fontSize: 19, fontWeight: FontWeight.w900)),
                SizedBox(height: 20),
                buildTextField('Enter the ID', _idController),
                SizedBox(height: 20),
                widget.deliveryKey == 'key_7' ? Column(
                  children: [
                    Text("Order Weights", style: TextStyle(color: Colors.black, fontSize: 19, fontWeight: FontWeight.w900)),
                    SizedBox(height: 20),
                    buildTextField('Enter the Weight', _weightController),
                    SizedBox(height: 20),
                  ],
                ) : Container(),
                Text("Signature", style: TextStyle(color: Colors.black, fontSize: 19, fontWeight: FontWeight.w900)),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(topRight: Radius.circular(10), topLeft: Radius.circular(10)),
                        child: Signature(
                          controller: _controller,
                          height: 150,
                          width: MediaQuery.of(context).size.width * 0.8,
                          backgroundColor: Colors.grey.shade400,
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        decoration: const BoxDecoration(borderRadius: BorderRadius.only(bottomRight: Radius.circular(10), bottomLeft: Radius.circular(10)), color: Colors.black),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          mainAxisSize: MainAxisSize.max,
                          children: <Widget>[
                            TextButton(
                              child: Text("DONE"),
                              onPressed: () async {
                                if (_controller.isNotEmpty) {
                                  final Uint8List? data = await _controller.toPngBytes();
                                  if (data != null) {
                                    await Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (BuildContext context) {
                                          return Scaffold(
                                            appBar: AppBar(),
                                            body: Center(
                                              child: Container(
                                                color: Colors.grey[300],
                                                child: Image.memory(data),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  }
                                }
                              },
                            ),
                            TextButton(
                              child: Text("CLEAR"),
                              onPressed: () {
                                setState(() => _controller.clear());
                              },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                RoundedButton(
                  text: 'CONFIRM DELIVERY',
                  buttonColor: AppColors.primary,
                  onPressed: () async {
                    if (_nameController.text != "") {
                      Uint8List? pngBytes = await _controller.toPngBytes();
                      dynamic signature;
                      if (pngBytes != null) {
                        signature = await writeToFile(pngBytes);
                      }
                      updateOrderStatus(
                        context,
                        widget.waybillNos,
                        widget.deliveryKey,
                        "Order delivered",
                        progress,
                        refresh: widget.refresh,
                        otherDetails: {
                          "receiver_name": _nameController.text,
                          "receiver_id": _idController.text,
                          "weight": _weightController.text != "" ? _weightController.text : "1",
                        },
                        signature: signature,
                        onSuccess: () {
                          Navigator.of(context).pop();
                        },
                      );
                    } else {
                      await showCoolAlert(context, false, "Please fill in the receiver's name");
                    }
                  },
                  horizontalPadding: 50,
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
