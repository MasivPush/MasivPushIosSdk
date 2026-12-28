//
//  CellphoneClient.swift
//  MasivPushIosSdk
//
//  Created by Masiv on 5/10/21.
//
import Foundation

class CellphoneClient{
    
    let httpClient: HttpClient = HttpClient()
    
    public func sentCellphone(masivCellphone: MasivCellphone, domainRequest: String,
                              completion: @escaping(_ masivResponse : MasivPushResponse) -> Void) {
        let json: [String: Any] = ["token": masivCellphone.token,
                                   "cellphone": masivCellphone.cellphone,
                                   "externalApplicationId": masivCellphone.externalAppId]
        let jsonData = try? JSONSerialization.data(withJSONObject: json)
        httpClient.sentRequest(url: domainRequest+"/api/management/cellphones", json: jsonData, completion: {
            (masivResponse) in
            completion(masivResponse)
        })
    }
}
