//
//  MasivRecipientId.swift
//  MasivPushIosSdk
//
//  Created by Masiv on 21/02/22.
//

class MasivRecipientId{
    
    var token: String
    var recipientId: String
    var externalAppId: String
    
    init(token: String, recipientId: String, externalAppId: String){
        self.token = token
        self.recipientId = recipientId
        self.externalAppId = externalAppId
    }
}
