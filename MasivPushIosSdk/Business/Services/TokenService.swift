//
//  AppDelegate.swift
//  AppleClientMasivian
//
//  Created by Masiv on 16/09/21.
//
import ObjectiveC

class TokenService: NSObject{
    
    var tokenClient: TokenClient = TokenClient()
    let masivPlatform = MasivPlatform.self
    var token = ""
    
    func registerToken(masivToken: MasivToken, domainRequest: String,
                       completion: @escaping(_ masivResponse : MasivPushResponse) -> Void){
        tokenClient.sentToken(token: masivToken.token, externalApplicationId: masivToken.externalApplicationId, platform: masivToken.platform, domainRequest: domainRequest, completion: {
            (masivResponse) in
            completion(masivResponse)
        })
    }
}
