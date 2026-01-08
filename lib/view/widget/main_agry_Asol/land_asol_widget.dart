import 'package:agriy_yeapp3clicks/view/widget/main_agry_Asol/Abaar_asol_widget.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';
class Land_Asol_Widget extends StatefulWidget {
  @override
  State<Land_Asol_Widget> createState() => _Land_Asol_WidgetState();
}

class _Land_Asol_WidgetState extends State<Land_Asol_Widget> {
  TextEditingController e2Controller = TextEditingController();
  TextEditingController e5Controller = TextEditingController();
  TextEditingController e6Controller = TextEditingController();
  TextEditingController e7Controller = TextEditingController();
  TextEditingController e9Controller = TextEditingController();
  TextEditingController e10Controller = TextEditingController();
  TextEditingController e11Controller = TextEditingController();
  TextEditingController e12Controller = TextEditingController();
  TextEditingController e13Controller = TextEditingController();
  TextEditingController e16Controller = TextEditingController();
  TextEditingController e17Controller = TextEditingController();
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
  Future<void> _submitForm() async {
    String e2Value = e2Controller.text;
    String e5Value = e5Controller.text;
    String e7Value = e6Controller.text;
    String e8Value = e7Controller.text;
    String e9Value = e9Controller.text;
    String e10Value = e10Controller.text;
    String e11Value = e11Controller.text;
    String e12Value = e12Controller.text;
    String e13Value = e13Controller.text;
    String e14Value = e16Controller.text;
    String e15Value = e17Controller.text;
    var url = Uri.parse('https://api.yemaneat.com/Create_farm.php');
    var response = await http.post(url, body: {
      'e2': e2Value,
      'e5': e5Value,
      'e7': e7Value,
      'e8': e8Value,
      'e9': e9Value,
      'e10': e10Value,
      'e11': e11Value,
      'e12': e12Value,
      'e13': e13Value,
      'e14': e14Value,
      'e15': e14Value,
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
                      builder: (context) => Abaar_asol_Widget(),
                    ),
                  );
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
  @override
  Widget build(BuildContext context) {
    // Center(child: Text('محتوى الارض')),
    return      SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 10),
            TextField(
              enabled: false,
              decoration: InputDecoration(
                labelText: 'الأرض',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(
                    color: Colors.white, // لون الحدود
                    width: 1.0, // عرض الحدود
                  ),
                ),
                contentPadding: const EdgeInsets.all(10.0),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                labelText: 'وصف الأرض',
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
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'العدد',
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
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: 'المساحة',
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
                  child: TextField(
                    enabled: false,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: ' المساحة بالهكتار',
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
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(5.0),
              ),
              child: DropdownButton<String>(
                isExpanded: true,
                items: [
                  DropdownMenuItem<String>(
                    alignment: Alignment.centerRight,
                    value: '_e2',
                    child: Text('Option 1',),
                  ),
                ],
                onChanged: (value) {
                  // معالجة تغيير القيمة في القائمة المنسدلة
                  // يمكنك تحديد وظيفة لهنا
                },

                hint: Text(
                  ' وحدة القياس المحلية',
                  style: GoogleFonts.cairo(
                      color: Color.fromRGBO(153, 153, 153, 1),
                      fontSize: 18),
                ),
                underline: SizedBox(),

              ),
            ),
            const SizedBox(height: 10),
            // العرض والطول
            Row(
              children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'العرض بالمتر',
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
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'الطول بالمتر',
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

            const SizedBox(height: 10),

            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: ' توع الملكية',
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
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: '  ملاحظات الملكية',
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
            // العرض والطول
            Row(
              children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: ' مبلغ الايجار',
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
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: ' دورية الايجار',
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
            ElevatedButton(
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

                  Text('تاريخ الشراء التقديري  '),
                  Spacer(),
                  Icon(Icons.calendar_month_rounded),
                ],
              ),
            ),
            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: ' سعر الشراء التقديري ',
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
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: ' القيمة   التقديرية الحالية ',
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
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: '  العملة ',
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


            // نوع نظام الري

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(5.0),
              ),
              child: DropdownButton<String>(
                isExpanded: true,
                items: [
                  DropdownMenuItem<String>(
                    alignment: Alignment.centerRight,
                    value: '_e2',
                    child: Text('Option 1',),
                  ),
                ],
                onChanged: (value) {
                  // معالجة تغيير القيمة في القائمة المنسدلة
                  // يمكنك تحديد وظيفة لهنا
                },

                hint: Text(
                  '   نوع نظام الري',
                  style: GoogleFonts.cairo(
                      color: Color.fromRGBO(153, 153, 153, 1),
                      fontSize: 18),
                ),
                underline: SizedBox(),

              ),
            ),
            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: '     ملاجظات  ',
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
              onPressed: () {
                _submitForm();
              },
              style: ElevatedButton.styleFrom(
                primary: Colors.green,
              ),
              child: Text('التالي',style: TextStyle(
                fontSize: 18,
                color: Colors.white,
              ),),
            ),
          ],
        ),
      ),
        );
  }
}