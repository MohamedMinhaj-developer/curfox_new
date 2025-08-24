import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/models/data/payment.dart';
import 'package:curfox/infrastructure/services/financeService.dart';
import 'package:curfox/infrastructure/services/resourceService.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/customDropdown.dart';
import 'package:curfox/screens/widgets/entryField.dart';
import 'package:curfox/screens/widgets/imagePicker.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:flutter/material.dart';
import 'dart:io';

class MakePaymentModal extends StatefulWidget {
  const MakePaymentModal({Key? key, required this.selectedDeposits, required this.refresh}) : super(key: key);
  final List<String> selectedDeposits;
  final Function refresh;

  @override
  _MakePaymentModalState createState() => _MakePaymentModalState();
}

class _MakePaymentModalState extends State<MakePaymentModal> {
  final TextEditingController _transactionNoController = new TextEditingController();
  final TextEditingController _remarkController = new TextEditingController();
  late Future<List<Payment>> future;
  dynamic selectedPaymentMethod;
  dynamic selectedImage;
  dynamic progress;

  @override
  void initState() {
    super.initState();
    future = ResourceService.fetchPaymentMethods();
  }

  @override
  void dispose() {
    _transactionNoController.dispose();
    _remarkController.dispose();
    super.dispose();
  }

  void setImage(File image) {
    setState(() {
      selectedImage = image;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ProgressHUD(
      child: Builder(builder: (BuildContext context) {
        progress = ProgressHUD.of(context);
        return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
            contentPadding: EdgeInsets.zero,
            content: Container(
              height: MediaQuery.of(context).orientation == Orientation.portrait ? 450 : MediaQuery.of(context).size.height,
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
              child: FutureBuilder(
                future: future,
                builder: (BuildContext context, AsyncSnapshot<List<Payment>> snapshot) {
                  if (snapshot.hasData) {
                    return Center(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            CustomDropdown(
                              selectedValue: selectedPaymentMethod != null ? selectedPaymentMethod : null,
                              itemList: snapshot.data?.map<DropdownMenuItem<String>>((Payment value) {
                                return DropdownMenuItem<String>(
                                  value: value.id.toString(),
                                  child: Text(
                                    value.name,
                                    style: TextStyle(color: Colors.black, fontSize: 16),
                                  ),
                                );
                              }).toList(),
                              hint: 'Payment Method',
                              onChanged: (value) {
                                setState(() {
                                  selectedPaymentMethod = value!;
                                });
                              },
                            ),
                            SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                              child: EntryField(
                                controller: _transactionNoController,
                                obscureText: false,
                                label: 'Transaction Number',
                                hint: 'Transaction Number',
                                borderRadius: 10,
                                maxLength: 9,
                              ),
                            ),
                            SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                              child: EntryField(controller: _remarkController, obscureText: false, label: 'Enter remarks', hint: 'Enter remarks', borderRadius: 10),
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              margin: EdgeInsets.fromLTRB(28, 0, 28, 0),
                              child: RoundedButton(
                                text: selectedImage == null ? 'Upload Payment Slip' : 'Remove Payment Slip',
                                buttonColor: selectedImage == null ? AppColors.gray['dark']! : AppColors.red['light']!,
                                borderRadius: 10,
                                onPressed: () {
                                  if (selectedImage == null) {
                                    showImagePickerOptions(context, setImage);
                                  } else {
                                    setState(() {
                                      selectedImage = null;
                                    });
                                  }
                                },
                              ),
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              margin: EdgeInsets.fromLTRB(28, 0, 28, 0),
                              child: RoundedButton(
                                text: 'Make Payment',
                                buttonColor: AppColors.primary,
                                horizontalPadding: 45,
                                borderRadius: 10,
                                onPressed: () async {
                                  if (selectedPaymentMethod != null) {
                                    progress.show();
                                    String res = await FinanceService.makePayment(_transactionNoController.text, int.parse(selectedPaymentMethod), _remarkController.text, widget.selectedDeposits);
                                    progress.dismiss();
                                    if (res == 'Success') {
                                      if (selectedImage != null) {
                                        List errors = [];
                                        progress.show();
                                        for (dynamic deposit in widget.selectedDeposits) {
                                          String imageRes = await FinanceService.uploadRiderDepositSlip(deposit, selectedImage);
                                          if (imageRes != "Success") {
                                            errors.add(imageRes);
                                          }
                                        }
                                        progress.dismiss();
                                        if (errors.length == 0) {
                                          await showCoolAlert(context, true, 'Payment made successfully');
                                          Navigator.of(context).pop();
                                          widget.refresh();
                                        } else {
                                          await showCoolAlert(context, false, errors[0]);
                                        }
                                      } else {
                                        await showCoolAlert(context, true, 'Payment made successfully');
                                        Navigator.of(context).pop();
                                        widget.refresh();
                                      }
                                    } else {
                                      await showCoolAlert(context, false, res);
                                    }
                                  } else {
                                    await showCoolAlert(context, false, 'Please select a payment method');
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else {
                    return LoadingIndicator();
                  }
                },
              ),
            ));
      }),
    );
  }
}
