import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';

import 'Seeding_widget.dart';
class Irrigation_widget extends StatefulWidget {
  @override
  State<Irrigation_widget> createState() => _Irrigation_widgetState();
}

class _Irrigation_widgetState extends State<Irrigation_widget> {
  TextEditingController aad5Controller = TextEditingController(text: '5');
  TextEditingController aad6Controller = TextEditingController();
  TextEditingController aad7Controller = TextEditingController();
  TextEditingController aad9Controller = TextEditingController();
  TextEditingController aad10Controller = TextEditingController();
  TextEditingController aad11Controller = TextEditingController();
  TextEditingController aad12Controller = TextEditingController();
  TextEditingController aad13Controller = TextEditingController();
  TextEditingController aad14Controller = TextEditingController();
  TextEditingController aad15Controller = TextEditingController();
  TextEditingController aad19Controller = TextEditingController();

  Future<void> _submitForm() async {
    String aad2Value = aad5Controller.text;
    String aad5Value = aad6Controller.text;
    String aad7Value = aad7Controller.text;
    String aad8Value = aad9Controller.text;
    String aad9Value = aad10Controller.text;
    String aad10Value = aad11Controller.text;
    String aad11Value = aad12Controller.text;
    String aadaad12Value = aad13Controller.text;
    String aad13Value = aad14Controller.text;
    String aad14Value = aad15Controller.text;
    String aad15Value = aad19Controller.text;


    var url = Uri.parse('https://api.yemaneat.com/agri_act_details.php');
    var response = await http.post(url, body: {
      'aad5': aad2Value,
      'aad6': aad5Value,
      'aad7': aad7Value,
      'aad9': aad8Value,
      'aad10': aad9Value,
      'aad11': aad10Value,
      'aad12': aad11Value,
      'aad13': aadaad12Value,
      'aad14': aad13Value,
      'aad15': aad14Value,
      'aad19': aad15Value,
    });
    if (response.statusCode == 200) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('تمت الاضافة'),
            content: Text('تم إرسال النموذج بنجاح'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Seeding_widget(),
                    ),
                  );
                  setState(() {
                    aad5Controller.text = '';
                    // dropdownValue = defaultValue;
                    // checkboxValues = List.generate(
                    //   checkboxValues.length,
                    //       (index) => defaultValue,
                    // );

                    // قم بتهيئة الحالة الافتراضية للفورم
                  });
                },
                child: Text('موافق'),
              ),
            ],
          );
        },
      );
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Error'),
            content: Text('حدث خطأ أثناء إرسال النموذج'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('موافق'),
              ),
            ],
          );
        },
      );
    }
  }
  DateTime selectedTime = DateTime.now();
  List<String> inputFields = ['', '', '', ''];
  void _showPopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Directionality(
            textDirection: TextDirection.rtl,
            child:SingleChildScrollView(
              child: AlertDialog(
                title: Text(' بند تكلفة '),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (int i = 0; i < inputFields.length; i++)
                      SizedBox(height:5),
                    TextField(
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: 'بند التكلفة',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(
                            color: Colors.white, // لون الحدود
                            width: 1.0, // عرض الحدود
                          ),
                        ),
                        contentPadding: const EdgeInsets.all(5.0),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height:5),
                    TextField(
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: '  الوصف',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(
                            color: Colors.white, // لون الحدود
                            width: 1.0, // عرض الحدود
                          ),
                        ),
                        contentPadding: const EdgeInsets.all(5.0),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height:5),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'الكمية ',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                borderSide: BorderSide(
                                  color: Colors.white, // لون الحدود
                                  width: 1.0, // عرض الحدود
                                ),
                              ),
                              contentPadding: const EdgeInsets.all(10.0),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child:   TextField(
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              labelText: 'العملة  ',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                borderSide: BorderSide(
                                  color: Colors.white, // لون الحدود
                                  width: 1.0, // عرض الحدود
                                ),
                              ),
                              contentPadding: const EdgeInsets.all(10.0),
                              filled: true,
                              fillColor: Colors.grey[300],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height:5),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'تكلفة الوحدة ',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                borderSide: BorderSide(
                                  color: Colors.white, // لون الحدود
                                  width: 1.0, // عرض الحدود
                                ),
                              ),
                              contentPadding: const EdgeInsets.all(10.0),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child:TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'اجمالي التكلفة  ',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                borderSide: BorderSide(
                                  color: Colors.white, // لون الحدود
                                  width: 1.0, // عرض الحدود
                                ),
                              ),
                              contentPadding: const EdgeInsets.all(10.0),
                              filled: true,
                              fillColor: Colors.grey[300],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height:5),
                    TextField(
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: '  ملاحظات',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(
                            color: Colors.white, // لون الحدود
                            width: 1.0, // عرض الحدود
                          ),
                        ),
                        contentPadding: const EdgeInsets.all(5.0),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        inputFields = ['', '', '', ''];
                      });
                      Navigator.of(context).pop();
                    },
                    child: Text('إلغاء'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // تعامل مع الضغط على زر الإضافة
                      // يمكنك استخدام القيم المدخلة في inputFields
                      setState(() {
                        inputFields = ['', '', '', ''];
                      });
                      Navigator.of(context).pop();
                    },
                    child: Text('إضافة'),
                  ),
                ],
              ),
            ));
      },
    );
  }
//رمز العملية
  List<String> dropdownItems = []; // قائمة العناصر المنسدلة
  late String selectedItem = '';
  // جلب البيانات من الخادم
  Future<void> fetchData() async {
    var url = Uri.parse('https://api.yemaneat.com/locatindropdown.php');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        dropdownItems = List<String>.from(data.map((item) => utf8.decode(item.toString().runes.toList())));
        if (dropdownItems.isNotEmpty) {
          selectedItem = dropdownItems[0];
        } else {
          selectedItem = '';
        }
      });
    } else {
      print('Failed to fetch data from server');
    }
  }
  @override
  void initState() {
    super.initState();
    fetchData(); // جلب البيانات عند تهيئة الصفحة
  }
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
    // Center(child: Text('محتوى الري')),
    return
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 0),
                    child: IconButton(
                      onPressed: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => Setup_land_widget()),
                        // );
                      },
                      icon: Container(
                        width: 120,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black,
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add, color: Colors.white),
                                SizedBox(width: 2),
                                // Text(
                                //   'إضافة جديد',
                                //   style: TextStyle(color: Colors.white),
                                // ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 0),
                    child:  ElevatedButton(
                      onPressed: _showPopup,
                      child: Text('بند تكلفة   '),
                    ),
                  ),
                  // إضافة فضاء مرن بين DropdownButton وIconButton

                ],
              ),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: DropdownButton<String>(
                  value: selectedItem,
                  hint: Text('  العملية  '),
                  onChanged: (newValue) {
                    setState(() {
                      selectedItem = newValue!;
                    });
                  },
                  items: dropdownItems.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 10),

              TextField(
                decoration: InputDecoration(
                  labelText: ' الارض ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                    borderSide: BorderSide(
                      color: Colors.white, // لون الحدود
                      width: 1.0, // عرض الحدود
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(10.0),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              SizedBox(height: 10),
              TextField(
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: '   مرحلة النمو  ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                    borderSide: BorderSide(
                      color: Colors.white, // لون الحدود
                      width: 1.0, // عرض الحدود
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(10.0),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(

                      decoration: InputDecoration(
                        labelText: 'المساحة ',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(
                            color: Colors.white, // لون الحدود
                            width: 1.0, // عرض الحدود
                          ),
                        ),
                        contentPadding: const EdgeInsets.all(10.0),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child:   TextField(

                      decoration: InputDecoration(
                        labelText: ' العدد ',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(
                            color: Colors.white, // لون الحدود
                            width: 1.0, // عرض الحدود
                          ),
                        ),
                        contentPadding: const EdgeInsets.all(10.0),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child:     ElevatedButton(
                      onPressed: () => _selectDateDepart(context),
                      style: ElevatedButton.styleFrom(
                        primary: Color.fromRGBO(224, 224, 224, 1.0),
                        textStyle: GoogleFonts.cairo(
                          fontSize: 18,
                        ),
                        padding: const EdgeInsets.all(10.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                      child: Row(
                        children: [

                          Text('من تاريخ '),
                          Spacer(),
                          Icon(Icons.calendar_month_rounded),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child:     ElevatedButton(
                      onPressed: () => _selectDateDepart(context),
                      style: ElevatedButton.styleFrom(
                        primary: Color.fromRGBO(224, 224, 224, 1.0),
                        textStyle: GoogleFonts.cairo(
                          fontSize: 18,
                        ),
                        padding: const EdgeInsets.all(10.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                      child: Row(
                        children: [

                          Text('الوقت    '),
                          Spacer(),
                          Icon(Icons.access_time),

                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),    Row(
                children: [
                  Expanded(
                    child:     ElevatedButton(
                      onPressed: () => _selectDateDepart(context),
                      style: ElevatedButton.styleFrom(
                        primary: Color.fromRGBO(224, 224, 224, 1.0),
                        textStyle: GoogleFonts.cairo(
                          fontSize: 18,
                        ),
                        padding: const EdgeInsets.all(10.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                      child: Row(
                        children: [

                          Text('من تاريخ '),
                          Spacer(),
                          Icon(Icons.calendar_month_rounded),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child:     ElevatedButton(
                      onPressed: () => _selectDateDepart(context),
                      style: ElevatedButton.styleFrom(
                        primary: Color.fromRGBO(224, 224, 224, 1.0),
                        textStyle: GoogleFonts.cairo(
                          fontSize: 18,
                        ),
                        padding: const EdgeInsets.all(10.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                      child: Row(
                        children: [

                          Text('الوقت    '),
                          Spacer(),
                          Icon(Icons.access_time),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: '  ملاحظات  ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                    borderSide: BorderSide(
                      color: Colors.white, // لون الحدود
                      width: 1.0, // عرض الحدود
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(10.0),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              SizedBox(height: 10),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  primary: Colors.green,
                ),
                child: Text('التالي',
                  style: GoogleFonts.cairo(
                    color: Colors.white,
                    fontSize: 18,
                  ),),
              ),
            ],
          ),
        ),
      );

  }
}