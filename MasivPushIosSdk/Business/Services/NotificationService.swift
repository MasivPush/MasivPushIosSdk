//
//  NotificationService.swift
//  AppleClientMasivian
//
//  Created by Masiv on 20/09/21.
//
import ObjectiveC

class NotificationService: NSObject{
    
    func registerEventReceived(userInfo: [AnyHashable: Any], country: String, token: String, externalAppId: String, domainRequest: String, completion: @escaping(_ masivResponse : MasivPushResponse) -> Void) {
      let masivNotification = MasivNotification(didReceiveRemoteNotification: userInfo)
        EventService().registerEvent(masivNotification: masivNotification, masivEventType: MasivEventType.Received, token: token, country: country, masivPlatform: MasivPlatform.Ios, externalAppId: externalAppId, domainRequest: domainRequest, completion: {masivResponse in
            completion(masivResponse)
        })
    }
}
