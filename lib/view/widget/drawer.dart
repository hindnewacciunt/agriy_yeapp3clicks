import 'package:flutter/material.dart';
// import 'package:flutter_date_picker/flutter_date_picker.dart';
import 'package:flutter_date_pickers/flutter_date_pickers.dart';
class FindTicketPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _FindTicketPageState();
  }
}

class _FindTicketPageState extends State<FindTicketPage> {
  DateTime selectedDateDepart = DateTime.now();

  Future<void> _selectDateDepart(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDateDepart,
      firstDate: DateTime(2022, 8),
      lastDate: DateTime(2050),
    );
    if (picked != null && picked != selectedDateDepart) {
      setState(() {
        selectedDateDepart = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => _selectDateDepart(context),
          child: Text('Select Date'),
        ),
      ),
    );
  }
}