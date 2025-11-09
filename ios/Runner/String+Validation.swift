//
//  String+Validation.swift
//  MTBSmsBanking
//
//  Created by Nadia Akbar Tumpa on 1/3/18.
//  Updated by Md Arifur From on 27/10/22
//  Copyright © 2018 MTB. All rights reserved.
//

import Foundation
import RNCryptor

extension String {
    
    func isValidPhoneNumber()->Bool //https://stackoverflow.com/questions/30658946/validate-bangladeshi-phone-number-with-optional-88-or-01-preceeding-11-digits
    {
        let number = self.whiteSpacesRemoved()
        let phoneRegex = "(^([+]{1}[8]{2}|0088)?(01){1}[3-9]{1}\\d{8})$" //"(^([+]{1}[8]{2}|0088)?(01){1}[5-9]{1}\\d{8})$"
        let predicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return  predicate.evaluate(with: number)
    }
    
    var isNumber: Bool {
        return !isEmpty && rangeOfCharacter(from: CharacterSet.decimalDigits.inverted) == nil
    }
    
    var isValidDouble: Bool{
        if Double(self) != nil{
            return true
        }
        return false
    }
    
    var floatValue: CGFloat {
        let float = (self as NSString).floatValue
        return CGFloat(float)
    }
    
    func isGPNumber()->Bool
    {
        let phoneRegex = "(^([+]{1}[8]{2}|0088)?(01){1}[3,7]{1}\\d{8})$" // (01[3,7]\d{8})$
        let predicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return  predicate.evaluate(with: self)
    }
    
    func isBLNumber()->Bool
    {
        let phoneRegex = "(^([+]{1}[8]{2}|0088)?(01){1}[4,9]{1}\\d{8})$" // (01[4,9]\d{8})$
        let predicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return  predicate.evaluate(with: self)
    }
    
    func isRobiNumber()->Bool
    {
        let phoneRegex = "(^([+]{1}[8]{2}|0088)?(01){1}[8]{1}\\d{8})$" // (01[8]\d{8})$
        let predicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return  predicate.evaluate(with: self)
    }
    
    func isAirtelNumber()->Bool
    {
        let phoneRegex = "(^([+]{1}[8]{2}|0088)?(01){1}[6]{1}\\d{8})$"
        let predicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return  predicate.evaluate(with: self)
    }
    
    func isTTNumber()->Bool
    {
        let phoneRegex = "(^([+]{1}[8]{2}|0088)?(01){1}[5]{1}\\d{8})$"
        let predicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return  predicate.evaluate(with: self)
    }
    
    func isCityCellNumber()->Bool
    {
        let phoneRegex = "(^([+]{1}[8]{2}|0088)?(01){1}[1]{1}\\d{8})$"
        let predicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return  predicate.evaluate(with: self)
    }
    
    func isValidEmail() -> Bool {
        let regex = try? NSRegularExpression(pattern: "^(((([a-zA-Z]|\\d|[!#\\$%&'\\*\\+\\-\\/=\\?\\^_`{\\|}~]|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])+(\\.([a-zA-Z]|\\d|[!#\\$%&'\\*\\+\\-\\/=\\?\\^_`{\\|}~]|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])+)*)|((\\x22)((((\\x20|\\x09)*(\\x0d\\x0a))?(\\x20|\\x09)+)?(([\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x7f]|\\x21|[\\x23-\\x5b]|[\\x5d-\\x7e]|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])|(\\([\\x01-\\x09\\x0b\\x0c\\x0d-\\x7f]|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}]))))*(((\\x20|\\x09)*(\\x0d\\x0a))?(\\x20|\\x09)+)?(\\x22)))@((([a-zA-Z]|\\d|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])|(([a-zA-Z]|\\d|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])([a-zA-Z]|\\d|-|\\.|_|~|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])*([a-zA-Z]|\\d|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])))\\.)+(([a-zA-Z]|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])|(([a-zA-Z]|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])([a-zA-Z]|\\d|-|_|~|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])*([a-zA-Z]|[\\x{00A0}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFEF}])))\\.?$", options: .caseInsensitive)
        return regex?.firstMatch(in: self, options: [], range: NSMakeRange(0, self.count)) != nil
    }
    
    func isValidName() -> Bool{
        let regex = try? NSRegularExpression(pattern: "^[\\p{L}\\.]{2,30}(?: [\\p{L}\\.]{2,30}){0,2}$", options: .caseInsensitive)

        return regex?.firstMatch(in: self, options: [], range: NSMakeRange(0, self.count)) != nil
    }
    
    /*func decodedString() -> String //base64Encoded
    {
        //let base64Encoded = "MDA0Ni0wMzEwMDEwNzk0"
        //""self value is: \(self)")
        let decodedData = Data(base64Encoded: self)!
        let decodedString = String(data: decodedData, encoding: .utf8)!
        return decodedString
    }*/
    
    func decodedString() -> String
    {
        do  {
            print("nadia akbar string value is : \(self)")
             let data: Data = Data(base64Encoded: self)! // Just get data from encrypted base64Encoded string.
            let decryptedData = try RNCryptor.decrypt(data: data, withPassword: getEncryptionPassword)
            let decryptedString = String(data: decryptedData, encoding: .utf8) // Getting original string, using same .utf8 encoding option,which we used for encryption.
           // //"" decryptedString is:\(decryptedString) ")
            return decryptedString ?? ""
        }
        catch {
            print("The error description is \(error.localizedDescription)")
            print("decryptedString is failed with error: \(error)")
            return ""
        }
    }
    
    /*func decryptTU(encryptedText : String, password: String) -> String {
        do  {
            let data: Data = Data(base64Encoded: encryptedText)! // Just get data from encrypted base64Encoded string.
            let decryptedData = try RNCryptor.decrypt(data: data, withPassword: password)
            let decryptedString = String(data: decryptedData, encoding: .utf8) // Getting original string, using same .utf8 encoding option,which we used for encryption.
            //""decryptedString is:\(decryptedString)")
            return decryptedString ?? ""
        }
        catch {
            //""decryptedString is failed with error: \(error)")
            return "FAILED"
        }
    }*/
    
    func encodedString() -> String{
        
         let data: Data = self.data(using: .utf8)!
         let encryptedData = RNCryptor.encrypt(data: data, withPassword: getEncryptionPassword)
         let encryptedString : String = encryptedData.base64EncodedString() // getting base64encoded string of encrypted data.
         return encryptedString
    }


    
    var doubleValue: Double {
        return (self as NSString).doubleValue
    }
    
    
    func maksingCardNumber() -> String
    {
        if self.isEmpty {
            return ""
        }
        var card = self
        let startIndex = card.index(card.startIndex, offsetBy: 6)
        let endIndex = card.index(card.startIndex, offsetBy: 12)
        card.replaceSubrange(startIndex..<endIndex, with: "***")
        return card
    }
    
    func prepareCardNumber() -> String
    {
//        //""self card calue is:\(self)")
        let cardNo = self.decodedString()
        let reversedCardNo = String(cardNo.reversed())
        return reversedCardNo
    }
    func chooseCardImageName() -> String{
        switch self {
        case "1":
            return "visaVirtualCard.png"
        case "2":
            return "masterCardQR.png"
        case "3":
            return "unionPay.png"
        
        default:
            return "visalogo.png"
        }
    }

    //: ### Base64 encoding a string
        func base64Encoded() -> String? {
            if let data = self.data(using: .utf8) {
                return data.base64EncodedString()
            }
            return nil
        }

    //: ### Base64 decoding a string
        func base64Decoded() -> Data? {
            if let data = Data(base64Encoded: self, options: .ignoreUnknownCharacters) {
                return data
            }
            return nil
        }
    
    /*
     CCCryptorStatus CCCrypt(
     CCOperation op,         /* kCCEncrypt, etc. */
     CCAlgorithm alg,        /* kCCAlgorithmAES128, etc. */
     CCOptions options,      /* kCCOptionPKCS7Padding, etc. */
     const void *key,
     size_t keyLength,
     const void *iv,         /* optional initialization vector */
     const void *dataIn,     /* optional per op and alg */
     size_t dataInLength,
     void *dataOut,          /* data RETURNED here */
     size_t dataOutAvailable,
     size_t *dataOutMoved)
     API_AVAILABLE(macos(10.4), ios(2.0));
    */
    
   /* func encryptusingRncryptor(strValue: String)
    {
        let cardnum = strValue.data(using: String.Encoding.utf8)!
        let encryptReq = RNCryptor.encrypt(data: cardnum, withPassword: getEncryptionPassword)
        //""encrypt card number data first tumpa: \(encryptReq)")
        let encryptCardNum = LoginHelper.getBase64EncidedString(encryptReq)
        //""encrypt card number is tumpa: \(encryptCardNum)")
    } */
    /*
     func isValidEmail(_ email: String) -> Bool { eta use kore dekhte hobe
         let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"

         let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
         return emailPred.evaluate(with: email)
     }
     
     */
     
    /*var containsValidCharacter: Bool {
        let characterSet = CharacterSet(charactersIn: "+88")
        let range = (self as NSString).rangeOfCharacter(from: characterSet)
        return range.location != NSNotFound
    } */
    
    func whiteSpacesRemoved() -> String {
      let number = self.replacingOccurrences(of: " ", with: "")
      return number.filter { $0 != Character(" ") }
    }
}
