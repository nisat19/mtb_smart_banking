import UIKit
import Flutter
import Foundation
import Contacts

@main
@objc class AppDelegate: FlutterAppDelegate {
    
    let contactStore = CNContactStore()
    var phoneContactList: [CNContact] = [CNContact]()
    var phoneContactListOriginal: [CNContact] = [CNContact]()
    var jsonStringValue = ""
    var result:FlutterResult? = nil
    
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let batteryChannel = FlutterMethodChannel(name: "smartbanking.mtb.com/data",
                                              binaryMessenger: controller.binaryMessenger)

    batteryChannel.setMethodCallHandler({
        [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      // This method is invoked on the UI thread.
        self?.result = result
        
        if let args = call.arguments as? Dictionary<String, Any>,
        
          let data = args["data"] as? String {
            switch call.method {
              case "getGlobalRequest":
                  result(
                        "{\"ClientIPAddress\":\"AwEREE\\/hP0Btr6ahnskAB2Pg\\/lSt9GugLeD3eI6SazztmJxErkknWabusqIn3iV3fVhuuvvefHXXr\\/CyoU6IXf\\/X7fE7yaUkq7UoLDqzE2D89g==\",\"ChannelId\":\"103\",\"EncryptedToken\":\"AwG+IrUzzBXOuw6vHExfs9YNsoKFkAsVLA4oIRxv\\/qG0gEXrmFpVcUv7DIbWMlLxcy4Vr1XhkinpMUNhHDnlG3+StD\\/GTMR207qTsEJ2Xu6Wkq0kDENHGsSCbgNv3szSAATF6z9zATKAONv8jXJo3XPRq3EBkNRJ2aV1xwmXBViM9gKHNbTen5dUwhcn8vT7Gy7NoeEj0BPgqIz10Q1B+iFgFwhgdyYpqcrYIAaionMBXKREiQid\\/byusvsjm+5iRSwNs+DQLwDH\\/D06dtP9NEnG\",\"SID\":\"AwGZHket1uo7f8PC\\/PcVMWfk5QAc06srdXKNTkdBbkQX0P1wqAu\\/j8dG6EX\\/dLc5om736H1Di08rj8U5V75srHxEru4dO6gaHrFGb9pn2R6mZ5AaEiTa\\/q+akWiqFKZi7tvd4ZcHa0DAIhjJU13uF856\",\"RequestReferenceCode\":\"AwFP59Cvd+yqSjFDXyY3mkRxNo6Bcq9l51lHtoiNgGDKAsQ3\\/O7yVEnJtqxJCFC3L\\/dZ2iRwGRPC7ZdgwlAgmbHbPz9M9r9dbz5sOem97KobkQ==\"}")
                  return
              case "getEncrypted":
                    result(data.encodedString())
                    return
              case "getDecrypted":
                result(data.decodedString())

                    return

//                     final platform = MethodChannel('smartbanking.mtb.com/data');
// final result = await platform.invokeMethod('pickImage', {'sourceType': 'camera'});

             case "pickImage":
             
//             if let data = "gallery" {
//                 //self?.handleImagePicking(sourceTypeString: sourceTypeString)
//             } else {
//                 result(FlutterError(code: "INVALID_ARGUMENTS", message: "Source type not provided", details: nil))
//             }
               return
                
            case "checkContactPermission":
                guard let contacts = self?.checkContactPermissions() else {
                   // result("Permission not given.")
                    return
                }
                print("nadia contactListArr count is: \(String(describing: contacts.count))")
                /*do {
                    print("nadia akbar tumpa is here now")
                    let jsonData = try JSONEncoder().encode(contacts)
                    if let jsonString = String(data: jsonData, encoding: .utf8) {
                        result(jsonString)
                    }
                } catch {
                    print("Error encoding JSON: \(error)")
                } */
                //result(self?.jsonStringValue)
                return

                case "getHasUserEmail":
                // let emailResult = true;
                //     result "true"
                    return
                
              case "shareUint8List":
                if let data = call.arguments as? String {
                    //self.shareData(data)
                } else {
                    result(FlutterError(code: "NULL_DATA", message: "Data is null", details: nil))
                }
                    return
              case "getDeviceActivationKey":
                    result("91583,8582,133612".encodedString())
                    return
              default:
                  result(FlutterMethodNotImplemented)
                  return
            }
        } else {
            result(FlutterError.init(code: "bad args", message: nil, details: nil))
            return
        }
    })

        GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
    
    func shareData(_ data: FlutterStandardTypedData) {
       guard let uiImage = UIImage(data: data.data) else {
           return
       }

       let activityViewController = UIActivityViewController(activityItems: [uiImage], applicationActivities: nil)
       self.window?.rootViewController?.present(activityViewController, animated: true, completion: nil)
   }
    
    func checkContactPermissions() -> [ContactList]? {
        let authorizationStatus = CNContactStore.authorizationStatus(for: .contacts)
        switch authorizationStatus {
        case .authorized:
            // Permission already granted
                
//            fetchContactList(completion: { contacts in
//                completion(contacts)
//            })
            print("Contact permission granted")
            return fetchContactList()
        case .notDetermined:
            // Request permission
          // return requestContactPermissions()//remove
            var contactListArr: [ContactList]?
            contactStore.requestAccess(for: .contacts) { (granted, error) in
                print("nadia akbar is: \(granted)")
                if granted {
                    print("Contact permission granted")
                    contactListArr =  self.fetchContactList()
                    
                } else {
                    print("Contact permission denied")
                    // Open Settings page
                    self.openSettings()
                }
            }
            return contactListArr
            /*var contactListArr: [ContactList] = [ContactList]()
            fetchContacts { (contacts, error) in
                if let error = error {
                    print("Error fetching contacts: \(error)")
                } else if let contacts = contacts {
                    print("Fetched \(contacts.count) contacts.")
                    // Now you have the contacts, you can use them as needed.
                    
                    contactListArr = contacts
                }
            }
            return contactListArr */
            
            //self.showAlert(title: "", message: "MTB app needs contact permission")
        case .denied, .restricted:
            // Permission denied or restricted
            print("Contact permission denied")
//            self.showAlert(title: "", message: "MTB app needs contact permission")
            // Open Settings page
            //openSettings()
        @unknown default:
            fatalError()
        }
        return nil
    }
    
    func fetchContactList() -> [ContactList] {
        var contactListArr: [ContactList] = [ContactList]()
        let keys = [CNContactGivenNameKey, CNContactFamilyNameKey, CNContactPhoneNumbersKey]
        let request = CNContactFetchRequest(keysToFetch: keys as [CNKeyDescriptor])
        do{
            if (self.phoneContactList.count > 0){
                self.phoneContactList.removeAll();
            }
            try self.contactStore.enumerateContacts(with: request) { contact, stopPointerIfYouWant in
                self.phoneContactList.append(contact)
//                        print(contact.givenName)
//                        print(contact.familyName)
//                        print(contact.phoneNumbers.first?.value.stringValue ?? "")
//                        print(contact.phoneNumbers.last?.value.stringValue ?? "")
                //print("Tota Contact \(self.phoneContactList.count)")
            }
        } catch let err{
            print("Failed to Load Contact ",err)
        }
        if (self.phoneContactListOriginal.count > 0){
            self.phoneContactListOriginal.removeAll();
        }
        self.phoneContactListOriginal = self.phoneContactList
        
        for contactObj in self.phoneContactListOriginal {
            var phoneList: [String] = [String]()
            
            for numbers in contactObj.phoneNumbers{
                let numberString = numbers.value.stringValue
                phoneList.append(numberString)
            }
//            print("nadia phoneList array is: \(phoneList)")
            let nameStr = "\(contactObj.givenName ) \(contactObj.familyName )"
           // print("phone nameStr is: \(nameStr)")
            //print("phone list count is: \(phoneList.count )")
            let contact = ContactList.init(displayName: "\(contactObj.givenName ) \(contactObj.familyName )", phones: phoneList)
            if (nameStr != " " && phoneList.count > 0){
                contactListArr.append(contact)
            }
            
        }
        let sortedContacts = contactListArr.sorted { $0.displayName ?? "" < $1.displayName ?? "" }
        do {
            print("nadia akbar tumpa is here now")
            let jsonData = try JSONEncoder().encode(sortedContacts)
            if let jsonString = String(data: jsonData, encoding: .utf8) {
                jsonStringValue = jsonString
                self.result!(jsonStringValue)
                //self.loadFlutterView(route: "checkContactPermission")
            }
        } catch {
            print("Error encoding JSON: \(error)")
        }
        
        return sortedContacts
    }
    
    func openSettings() {
        if let settingsURL = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(settingsURL)
        }
    }
}
