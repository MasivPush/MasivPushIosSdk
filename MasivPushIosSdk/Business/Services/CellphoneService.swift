//
//  CellphoneService.swift
//  MasivPushIosSdk
//
//  Created by Masiv on 5/10/21.
//
import ObjectiveC

class CellphoneService: NSObject{
    
    var cellphoneClient: CellphoneClient = CellphoneClient()

    func registerCellphone(masivCellphone: MasivCellphone, domainRequest: String,
                           completion: @escaping(_ masivResponse : MasivPushResponse) -> Void){
        cellphoneClient.sentCellphone(masivCellphone: masivCellphone, domainRequest: domainRequest, completion: {
            (masivResponse) in
            completion(masivResponse)
        })
    }
}
