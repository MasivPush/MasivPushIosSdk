//
//  AppDelegate.swift
//  AppleClientMasivian
//
//  Created by Masiv on 16/09/21.
//
import Foundation

class EventClient{
    
    public func sentEvent(masivEvent: MasivEvent, domainRequest: String,
                          completion: @escaping(_ masivResponse : MasivPushResponse) -> Void) {
        let json: [String?: Any] = ["cellphone": masivEvent.cellphone == nil ? NSNull() : masivEvent.cellphone!,
                                    "recipientId": masivEvent.recipientId == nil ? NSNull() : masivEvent.recipientId!,
                                   "platform": masivEvent.platform.rawValue,
                                   "token": masivEvent.token,
                                   "eventType": masivEvent.eventType.rawValue,
                                   "applicationId": masivEvent.applicationId,
                                   "eventTimestamp": masivEvent.eventTimestamp,
                                   "location": masivEvent.location,
                                   "imageUrl": masivEvent.imageUrl == nil ? NSNull() : masivEvent.imageUrl!,
                                   "precedence": masivEvent.precedence,
                                   "creationDate": masivEvent.creationDate,
                                   "sentDate": masivEvent.sentDate,
                                   "campaignId": masivEvent.campaignId == nil ? NSNull() : masivEvent.campaignId!,
                                   "campaignName": masivEvent.campaignName == nil ? NSNull() : masivEvent.campaignName!,
                                   "notificationId": masivEvent.notificationId,
                                   "isTrial": masivEvent.isTrial == nil ? NSNull() : masivEvent.isTrial!,
                                   "clientId": masivEvent.clientId,
                                   "userId": masivEvent.userId,
                                   "userName": masivEvent.userName]
        let jsonData = try? JSONSerialization.data(withJSONObject: json)
        HttpClient().sentRequest(url: domainRequest+"/webhook/events", json: jsonData, completion: {
            masivResponse in
            completion(masivResponse)
        })
    }
}
