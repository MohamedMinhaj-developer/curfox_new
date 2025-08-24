import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/screens/widgets/customDropdown.dart';
import 'package:curfox/screens/widgets/entryField.dart';
import 'package:curfox/screens/widgets/rearButton.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'customAppbar.dart';

class Filters extends StatefulWidget {
  const Filters({
    Key? key,
    this.waybill = false,
    this.customerName = false,
    this.customerMobile = false,
    this.createdDate = false,
    this.refNo = false,
    this.financeStatus = false,
    required this.setFilters,
    required this.filters,
    this.createdDateFilterKey = 'created_at',
  }) : super(key: key);
  final bool waybill;
  final bool customerName;
  final bool customerMobile;
  final bool createdDate;
  final bool refNo;
  final bool financeStatus;
  final dynamic filters;
  final Function setFilters;
  final String createdDateFilterKey;

  @override
  _FiltersState createState() => _FiltersState();
}

class _FiltersState extends State<Filters> {
  TextEditingController _waybillController = new TextEditingController();
  TextEditingController _customerController = new TextEditingController();
  TextEditingController _customerMobileController = new TextEditingController();
  TextEditingController _createdDateController = new TextEditingController();
  TextEditingController _refNoController = new TextEditingController();
  dynamic _selectedFinanceStatus;

  @override
  void initState() {
    _waybillController.text = widget.filters['waybill_number'] != null ? widget.filters['waybill_number'] : '';
    _customerController.text = widget.filters['customer_name'] != null ? widget.filters['customer_name'] : '';
    _customerMobileController.text = widget.filters['customer_phone'] != null ? widget.filters['customer_phone'] : '';
    _createdDateController.text = widget.filters[widget.createdDateFilterKey] != null ? widget.filters[widget.createdDateFilterKey] : '';
    _refNoController.text = widget.filters['ref_no'] != null ? widget.filters['ref_no'] : '';
    _selectedFinanceStatus = widget.filters['status'] != null ? widget.filters['status'] : null;
    super.initState();
  }

  @override
  void dispose() {
    _waybillController.dispose();
    _customerController.dispose();
    _customerMobileController.dispose();
    _createdDateController.dispose();
    _refNoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(context, title: "Apply Filters", showHomeIcon: false, onBackPressed: () {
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
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 5,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.5 : MediaQuery.of(context).size.width * 0.3,
                            height: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.5 : MediaQuery.of(context).size.width * 0.3,
                            child: Lottie.asset(
                              'assets/animations/filterVertical.json',
                            ),
                          ),
                          Container(
                            width: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.3 : MediaQuery.of(context).size.width * 0.3,
                            height: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.3 : MediaQuery.of(context).size.width * 0.3,
                            child: Lottie.asset(
                              'assets/animations/filter.json',
                            ),
                          ),
                          SizedBox(width: 30)
                        ],
                      ),
                      widget.waybill
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: EntryField(
                                controller: _waybillController,
                                obscureText: false,
                                label: 'Waybill Number',
                                hint: 'Enter Waybill Number',
                                borderRadius: 5,
                                enableClear: true,
                              ),
                            )
                          : Container(),
                      widget.refNo
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: EntryField(
                                controller: _refNoController,
                                obscureText: false,
                                label: 'Ref No',
                                hint: 'Enter Reference Number',
                                borderRadius: 5,
                                enableClear: true,
                              ),
                            )
                          : Container(),
                      widget.customerName
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: EntryField(
                                controller: _customerController,
                                obscureText: false,
                                label: 'Customer Name',
                                hint: 'Enter Customer Name',
                                borderRadius: 5,
                                enableClear: true,
                              ),
                            )
                          : Container(),
                      widget.customerMobile
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: EntryField(
                                controller: _customerMobileController,
                                obscureText: false,
                                label: 'Customer Mobile',
                                hint: 'Enter Customer Mobile',
                                borderRadius: 5,
                                enableClear: true,
                              ),
                            )
                          : Container(),
                      widget.refNo
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Container(
                                width: MediaQuery.of(context).size.width,
                                margin: const EdgeInsets.symmetric(horizontal: 20),
                                child: CustomDropdown(
                                  selectedValue: _selectedFinanceStatus,
                                  itemList: ['f_key_1', 'f_key_2', 'f_key_3'].map<DropdownMenuItem<String>>((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(
                                        Constants.financeStatusMap[value]!['name'].toString()[0] + Constants.financeStatusMap[value]!['name'].toString().toLowerCase().substring(1),
                                        style: TextStyle(color: Colors.black, fontSize: 16),
                                      ),
                                    );
                                  }).toList(),
                                  hint: "Select Status",
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedFinanceStatus = value!;
                                    });
                                  },
                                  borderRadius: 5,
                                ),
                              ))
                          : Container(),
                      widget.createdDate
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: EntryField(
                                controller: _createdDateController,
                                obscureText: false,
                                label: 'Created Date',
                                hint: 'Select Created Date',
                                borderRadius: 5,
                                enableClear: true,
                                readOnly: true,
                                isDatePicker: true,
                              ),
                            )
                          : Container(),
                    ],
                  ),
                ),
              ),
              RearButton(
                text: "Clear all",
                color: AppColors.red['light']!,
                onPressed: () async {
                  widget.setFilters({});
                  Navigator.of(context).pop();
                },
              ),
              RearButton(
                text: "Apply",
                color: AppColors.primary,
                onPressed: () async {
                  dynamic filters = {
                    "waybill_number": _waybillController.text != "" ? _waybillController.text : null,
                    "customer_name": _customerController.text != "" ? _customerController.text : null,
                    "customer_phone": _customerMobileController.text != "" ? _customerMobileController.text : null,
                    widget.createdDateFilterKey: _createdDateController.text != "" ? "${_createdDateController.text} to ${_createdDateController.text}" : null,
                    "ref_no": _refNoController.text != "" ? _refNoController.text : null,
                    "status": _selectedFinanceStatus,
                  };
                  widget.setFilters(filters);
                  Navigator.of(context).pop();
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
