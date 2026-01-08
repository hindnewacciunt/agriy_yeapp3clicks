import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class FormViewModel extends ChangeNotifier {
  String _maa1 = "";
  String _maa2 = "";
  String _maa3 = "";
  String _maa4 = "";
  String _maa5 = "";
  String _e6 = "";

  void setField1(String value) {
    _maa1 = value;
    notifyListeners();
  }

  void setField2(String value) {
    _maa2 = value;
    notifyListeners();
  }

  void setField3(String value) {
    _maa3 = value;
    notifyListeners();
  }

  void setField4(String value) {
    _maa4 = value;
    notifyListeners();
  }

  void setField5(String value) {
    _maa5 = value;
    notifyListeners();
  }

  void setField6(String value) {
    _e6 = value;
    notifyListeners();
  }

  void submitForm() {
    _submitForm();
  }

  Future<void> _submitForm() async {
    var url = Uri.parse('https://api.yemaneat.com/create.php');
    var response = await http.post(url, body: {
      'maa1': _maa1,
      'maa2': _maa2,
      'maa3': _maa3,
      'maa4': _maa4,
      'maa5': _maa5,
      'e6': _e6,
    });

    // قم بمعالجة الاستجابة هنا
    if (response.statusCode == 200) {
      // تم إدخال البيانات بنجاح
      // قم بتنفيذ الإجراءات اللازمة بعد إدخال البيانات
    } else {
      // حدث خطأ أثناء إدخال البيانات
      // قم بمعالجة الخطأ هنا
    }
  }
}