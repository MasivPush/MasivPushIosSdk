//
//  RecipientIdClient.swift
//  MasivPushIosSdk
//
//  Created by Masiv on 21/02/22.
//
import Foundation

class RecipientIdClient{
    
    let httpClient: HttpClient = HttpClient()

    public func sentRecipientId(masivRecipientId: MasivRecipientId, domainRequest: String,
                                completion: @escaping(_ masivResponse : MasivPushResponse) -> Void) {
        let json: [String: Any] = ["token": masivRecipientId.token,
                                   "externalApplicationId": masivRecipientId.externalAppId,
                                   "recipientId": masivRecipientId.recipientId]
        let jsonData = try? JSONSerialization.data(withJSONObject: json)
        httpClient.sentRequest(url: domainRequest+"/api/management/recipients", json: jsonData, completion: {
            (masivResponse) in
            completion(masivResponse)
        })
    }
}
