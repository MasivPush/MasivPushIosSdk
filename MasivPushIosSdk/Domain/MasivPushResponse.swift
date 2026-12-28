//
//  MasivPushResponse.swift
//  MasivPushIosSdk
//
//  Created by Masiv on 17/03/22.
//

public class MasivPushResponse{
    
    private var successful: Bool
    private var message: String
    
    init(successful: Bool, message: String){
        self.successful = successful
        self.message = message
    }
    
    public func isSuccessful() -> Bool {
        return successful
    }
    
    public func getMessage() -> String{
        return message
    }
}
