import 'dart:convert';

import 'package:flutter/services.dart';

class Helper {
  const Helper._();

  static String getNavigationFile() {
    String fileStr = "";
    try {
      String traceString = StackTrace.current.toString().split("\n")[4];
      int indexOfFileName = traceString.indexOf(RegExp(r'[A-Za-z_1-9/:1-9]+.dart'));
      if (traceString.contains("#")) {
        fileStr = traceString.substring(indexOfFileName);
      } else {
        // web
        traceString = StackTrace.current.toString().split("\n")[5];
        int indexOfFileName = traceString.indexOf(RegExp(r'[A-Za-z_1-9/:1-9]+.dart'));
        fileStr = traceString.substring(indexOfFileName);
        var strList = fileStr.split(" ");
        fileStr = "${strList[0]}:${strList[1]})".replaceAll("packages/", "package:");
      }
    } catch (e) {
      // NoThing
    }
    return fileStr;
  }

  static String convertJsonString(Object value) {
    try {
      if (value is String) {
        final js = jsonDecode(value);
        if (js is Map || js is List) {
          return value;
        }
      }
      final jsStr = json.encode(value);
      return jsStr;
    } catch (e) {
      final jsStr = value.toString();
      return jsStr;
    }
  }

  static String prettyJson(dynamic js) {
    try {
      var spaces = ' ';
      var encoder = JsonEncoder.withIndent(spaces);
      return encoder.convert(js);
    } catch (e) {
      return js.toString();
    }
  }

  /// 复制文本
  static Future<void> copyText(String txt) async {
    await Clipboard.setData(ClipboardData(text: txt));
    return;
  }
}