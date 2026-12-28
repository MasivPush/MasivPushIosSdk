//
//  AppDelegate.swift
//  AppleClientMasivian
//
//  Created by Masiv on 16/09/21.
//
import Foundation

class TokenClient{
    
    let httpClient: HttpClient = HttpClient()

    public func sentToken(token: String, externalApplicationId: String, platform: MasivPlatform, domainRequest: String, completion: @escaping(_ masivResponse : MasivPushResponse) -> Void){
        let json: [String: Any] = ["token": token,
                                   "externalApplicationId": externalApplicationId,
                                   "platform": MasivPlatform.Ios.rawValue]
        let jsonData = try? JSONSerialization.data(withJSONObject: json)
        httpClient.sentRequest(url: domainRequest+"/api/management/tokens", json: jsonData, completion: {
            masivResponse in
            completion(masivResponse)
        })
    }
}
