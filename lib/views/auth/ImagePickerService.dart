import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';

// class ImagePickerService {
//  // static const platform = MethodChannel('smartbanking.mtb.com/data');

//   Future<void> pickImage(String sourceType) async {
//     try {
//       //final result = await platform.invokeMethod('pickImage', {'sourceType': sourceType});
//       //print('Image Data: $result');  // base64 encoded image string
//        var result = await AppHelper.platform
//         .invokeMethod('pickImage', {'sourceType': sourceType});
//       // var result = await AppHelper.platform
//       //   .invokeMethod('checkContactPermission', {'data': ''});
//         print('nadia Image Data: $result'); 
//     //final data = jsonDecode(result);

//     } on PlatformException catch (e) {
//       print("Failed to pick image: '${e.message}'");
//     }
//   }
// }

// final imagePickerService = ImagePickerService();
// imagePickerService.pickImage('camera');  // To open camera
// imagePickerService.pickImage('gallery'); 


class ImagePickerService {
  static const MethodChannel _channel = MethodChannel('smartbanking.mtb.com/data');

  Future<String?> pickImage(String sourceType) async {
    try {
      // Ensure sourceType is either 'camera' or 'gallery'
      if (sourceType != 'camera' && sourceType != 'gallery') {
        throw ArgumentError("Source type must be either 'camera' or 'gallery'");
      }

      // Call the native method to pick an image
      final String? imagePath = await _channel.invokeMethod('pickImage', {'sourceType': sourceType});
      return imagePath;
    } on PlatformException catch (e) {
      return null;
    }
  }
}