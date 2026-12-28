//
//  RecipientIdService.swift
//  MasivPushIosSdk
//
//  Created by Masiv on 21/02/22.
//

import ObjectiveC

class RecipientIdService: NSObject{
    
    var recipientIdClient: RecipientIdClient = RecipientIdClient()
    
    func registerRecipientId(masivRecipientId: MasivRecipientId, domainRequest: String,
                             completion: @escaping(_ masivResponse : MasivPushResponse) -> Void){
        recipientIdClient.sentRecipientId(masivRecipientId: masivRecipientId, domainRequest: domainRequest, completion: {
            (masivResponse) in
            completion(masivResponse)
        })
    }
}
