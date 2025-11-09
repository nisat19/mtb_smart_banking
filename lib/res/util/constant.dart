import 'package:mtb_smart_banking/res/util/mask_text_input.dart';

var maskFormate = MaskTextInputFormatter(
  mask: '(+88) #####-###-###',
  filter: {"#": RegExp(r'[0-9]')},
);

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(this);
  }

  bool hasDynamicValidate(String reg) {
    return RegExp(reg).hasMatch(this);
  }
}

// Future<String> getAssetPath(String asset) async {
//   final path = await getLocalPath(asset);
//   await Directory(dirname(path)).create(recursive: true);
//   final file = File(path);
//   if (!await file.exists()) {
//     final byteData = await rootBundle.load(asset);
//     await file.writeAsBytes(byteData.buffer
//         .asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));
//   }
//   return file.path;
// }

// Future<String> getLocalPath(String path) async {
//   return '${(await getApplicationSupportDirectory()).path}/$path';
// }