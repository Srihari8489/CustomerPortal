import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class IconMapper {
  static final Map<String, IconData> reactToFlutter = {
    'AiOutlineLaptop': AntDesign.laptop,
    'AiFillPrinter': AntDesign.printer,
    'AiFillAlert': AntDesign.warning,
    'AiOutlineCloud': AntDesign.cloud,
    'AiOutlineSetting': AntDesign.setting,
    'AiOutlineDatabase': AntDesign.database,
    'AiOutlineMobile': AntDesign.mobile1,
    'AiOutlineWifi': AntDesign.wifi,
    'AiOutlineBell': AntDesign.notification,
    'AiOutlineTool': AntDesign.tool,
    'AiOutlineFile': AntDesign.file1,
    'AiOutlineMail': AntDesign.mail,
    'AiOutlineCamera': AntDesign.camera,
    'AiOutlineShop': AntDesign.shoppingcart,
    'AiOutlineAlert': AntDesign.exclamationcircle,
  };

  /// ✅ returns null if not found (single responsibility)
  static IconData? get(String key) {
    return reactToFlutter[key];
  }

  static List<String> get iconKeys => reactToFlutter.keys.toList();
}
