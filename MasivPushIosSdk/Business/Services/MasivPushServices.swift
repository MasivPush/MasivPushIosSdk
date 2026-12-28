//
//  AppDelegate.swift
//  AppleClientMasivian
//
//  Created by Masiv on 28/09/2021
import UIKit
import UserNotifications

public class MasivPushServices: UIResponder{
    
    let gcmMessageIDKey = "gcm.message_id"
    var token = ""
    var externalAppId = ""
    var domainRequest = "https://pushprod.masivapp.com"
    var isValidExternalAppId = false
    let defaults = UserDefaults.standard
    
    public override init() {
    }
    
    public func registerDataNotification(didReceiveRemoteNotification userInfo: [AnyHashable: Any], country: String? = "Unknown", completion: @escaping(_ masivResponse : MasivPushResponse) -> Void) {
        let keyNotification = userInfo[self.gcmMessageIDKey] as! String
        let response = MasivPushResponse(successful: false, message: "The external applicationId not valid")
        if(!self.isValidExternalAppId){
            NSLog(response.getMessage(), self.externalAppId)
            completion(response)
        }else if(self.defaults.string(forKey: keyNotification) == nil){
            NotificationService().registerEventReceived(userInfo: userInfo, country: country!, token: self.token, externalAppId: self.externalAppId, domainRequest: self.domainRequest, completion: {
                (masivResponse) in
                completion(masivResponse)
            })
            self.defaults.set("true",forKey: keyNotification)
            self.defaults.synchronize()
        }
    }
    
    @available(iOS 10.0, *)
    public func registerEventOpened(didReceive response: UNNotificationResponse, country: String? = "Unknown",
                                    completion: @escaping(_ masivResponse : MasivPushResponse) -> Void) {
        let masivNotification = MasivNotification(didReceiveRemoteNotification: response.notification.request.content.userInfo)
        EventService().registerEvent(masivNotification: masivNotification, masivEventType: MasivEventType.Opened, token: self.token, country: country!, masivPlatform: MasivPlatform.Ios, externalAppId: self.externalAppId, domainRequest: self.domainRequest, completion: {
            (masivResponse) in
            completion(masivResponse)
            self.removeObjectKeyMemory(key: response.notification.request.content.userInfo[self.gcmMessageIDKey] as! String)
        })
    }
    
    public func saveToken(didReceiveRegistrationToken fcmToken: String?) {
          self.token = String(fcmToken!)
    }
    
    public func registerCellphone(cellphone: String?,
                                  completion: @escaping(_ masivResponse : MasivPushResponse) -> Void) {
        let response = MasivPushResponse(successful: false, message: "Cellphone number is required to be register")
        if(cellphone == nil || cellphone?.count == 0){
            NSLog(response.getMessage(), "")
            completion(response)
        }else{
            let masivCellphone = MasivCellphone(token: self.token, cellphone: cellphone!, externalAppId: self.externalAppId)
            CellphoneService().registerCellphone(masivCellphone: masivCellphone, domainRequest: self.domainRequest, completion: {
                (masivResponse) in
                completion(masivResponse)
            })
        }
    }
    
    public func resgisterRecipientId(recipientId: String?,
                                     completion: @escaping(_ masivResponse : MasivPushResponse) -> Void) {
        let response = MasivPushResponse(successful: false, message: "RecipientId is required to be register")
        if(recipientId == nil || recipientId?.count == 0){
            NSLog(response.getMessage())
            completion(response)
        }else{
            let masivRecipientId = MasivRecipientId(token: self.token, recipientId: recipientId!, externalAppId: self.externalAppId)
            RecipientIdService().registerRecipientId(masivRecipientId: masivRecipientId, domainRequest: domainRequest, completion: {
                (masivResponse) in
                completion(masivResponse)
            })
        }
    }
    
    public func isApplicationNotInactive() -> Bool {
        var isActive = false
        if(defaults.string(forKey: "active") == "active"){
            isActive = true
        }
        return isActive
    }
    
    public func setApplicationStatusActive() {
        if (UIApplication.shared.applicationState == .active){
            defaults.set("active",forKey: "active")
        }
    }
    
    public func setApplicationStatusInactive() {
        removeObjectKeyMemory(key: "active")
    }
    
    public func initService(externalAppId: String, completion: @escaping(_ masivResponse : MasivPushResponse) -> Void){
        let response = MasivPushResponse(successful: false, message: "Your external applicationId must contain the word ios")
        if(externalAppId.contains("ios")){
            self.externalAppId = externalAppId
            self.isValidExternalAppId = true
            let masivToken = MasivToken(token: self.token,externalApplicationId: externalAppId, platform: MasivPlatform.Ios )
            TokenService().registerToken(masivToken: masivToken, domainRequest: self.domainRequest, completion:{
                (masivResponse) in
                completion(masivResponse)
            })
        }else{
            NSLog(response.getMessage(), self.externalAppId)
            completion(response)
        }
    }
        
    private func removeObjectKeyMemory(key : String) {
        defaults.removeObject(forKey: key)
        defaults.synchronize()
    }
    
    private func setObjectKeyMemory(key : String, value: String) {
        defaults.set(value,forKey: key)
        defaults.synchronize()
    }
    
    @available(iOS 10.0, *)
    public func openUrl(clickAction : String?) {
        if let clickAction = clickAction, let url = URL(string: clickAction){
            if let scheme = url.scheme, scheme.contains("http") {
                UIApplication.shared.open(url)
            } else { //deeplink
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }
    }
}

extension DispatchQueue {
    static func background(delay: Double = 0.0, background: (()->Void)? = nil, completion: (() -> Void)? = nil) {
        DispatchQueue.global(qos: .background).async {
            background?()
            if let completion = completion {
                DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: {
                    completion()
                })
            }
        }
    }
}
