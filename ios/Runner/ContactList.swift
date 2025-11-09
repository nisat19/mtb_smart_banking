//
//  ContactList.swift
//  Runner
//
//  Created by Nadia Akbar Tumpa on 2/25/24.
//

import Foundation

class ContactList: Codable {
    var phones: [String]?
    var displayName: String?
    
    init( displayName:String, phones:[String]){
        self.phones = phones
        self.displayName = displayName
    }
}
