import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Tool_asol_Widget extends StatefulWidget {
  @override
  State<Tool_asol_Widget> createState() => _Tool_asol_WidgetState();
}

class _Tool_asol_WidgetState extends State<Tool_asol_Widget> {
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
    // Center(child: Text('محتوى الارض')),
    return       // Center(child: Text('محتوى المعدات')),
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [

              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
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
                        '  نوع المعدة',
                        style: GoogleFonts.cairo(
                            color: Color.fromRGBO(153, 153, 153, 1),
                            fontSize: 18),
                      ),
                      underline: SizedBox(),

                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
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
                        '  العدد ',
                        style: GoogleFonts.cairo(
                            color: Color.fromRGBO(153, 153, 153, 1),
                            fontSize: 18),
                      ),
                      underline: SizedBox(),

                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              TextField(

                decoration: InputDecoration(
                  labelText: 'وصف المعدة',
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
                    '  نوع الملكية',
                    style: GoogleFonts.cairo(
                        color: Color.fromRGBO(153, 153, 153, 1),
                        fontSize: 18),
                  ),
                  underline: SizedBox(),

                ),
              ),
              SizedBox(height: 10),
              TextField(
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: '   ملاحظات نوع الملكية',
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
                  labelText: '  نوع الالة -بلد المصنع',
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

                    Text('تاريخ الشراء  التقديري '),
                    Spacer(),
                    Icon(Icons.calendar_month_rounded),
                  ],
                ),
              ),
              SizedBox(height: 16.0),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'سعر الشراء التقديري',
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
              SizedBox(height: 16.0),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: ' القيمة  التقديري',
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
                        '  حالة الاصل ',
                        style: GoogleFonts.cairo(
                            color: Color.fromRGBO(153, 153, 153, 1),
                            fontSize: 18),
                      ),
                      underline: SizedBox(),

                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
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
                        '   العملة',
                        style: GoogleFonts.cairo(
                            color: Color.fromRGBO(153, 153, 153, 1),
                            fontSize: 18),
                      ),
                      underline: SizedBox(),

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
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  primary: Colors.green,
                ),
                child: Text('التالي',),
              ),
            ],
          ),
        ),
      );

  }
}