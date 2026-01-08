import 'package:flutter/material.dart';

class WorkerWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'اسم العامل',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(
                    color: Colors.white,
                    width: 1.0,
                  ),
                ),
                contentPadding: const EdgeInsets.all(10.0),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'نوع العمل - المسمى الوظيفي ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(
                    color: Colors.white,
                    width: 1.0,
                  ),
                ),
                contentPadding: const EdgeInsets.all(10.0),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: '  الراتب ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(
                    color: Colors.white,
                    width: 1.0,
                  ),
                ),
                contentPadding: const EdgeInsets.all(10.0),
                filled: true,
                fillColor: Colors.grey[200],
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
                        child: Text(
                          'Option 1',
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      // معالجة تغيير القيمة في القائمة المنسدلة
                      // يمكنك تحديد وظيفة هنا
                    },
                    hint: Text(
                      '   دوري الراتب',
                      style: TextStyle(
                        color: Color.fromRGBO(153, 153, 153, 1),
                        fontSize: 18,
                      ),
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
                        child: Text(
                          'Option 1',
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      // معالجة تغيير القيمة في القائمة المنسدلة
                      // يمكنك تحديد وظيفة هنا
                    },
                    hint: Text(
                      '  العملة ',
                      style: TextStyle(
                        color: Color.fromRGBO(153, 153, 153, 1),
                        fontSize: 18,
                      ),
                    ),
                    underline: SizedBox(),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            SizedBox(height: 10),

            SizedBox(height: 16),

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