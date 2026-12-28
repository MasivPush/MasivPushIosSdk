//
//  HttpClient.swift
//  MasivPushIosSdk
//
//  Created by Masiv on 5/10/21.
//
import Foundation

class HttpClient{

    public func sentRequest(url: String, json: Data?, completion: @escaping(_ masivResponse: MasivPushResponse) -> Void){
        let request = getRequest(url: url, json: json)
        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
            if let error = error as NSError? {
                NSLog("Error took place:\n"+(error as? String ?? ""), "")
                completion(MasivPushResponse(successful: false, message: (error as? String ?? "")))
            }
            
            if let data = data, let dataString = String(data: data, encoding: .utf8), let response = (response as? HTTPURLResponse) {
                if response.statusCode == 200 {
                    completion(MasivPushResponse(successful: true, message: dataString))
                } else {
                    completion(MasivPushResponse(successful: false, message: dataString))
                }
                NSLog("Response data Http request:\n"+dataString , "")
            }
        }
        task.resume()
    }
        
    private func getRequest(url: String, json: Data?) -> URLRequest{
        let url = URL(string: url)
        guard let requestUrl = url else { fatalError() }
        var request = URLRequest(url: requestUrl)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        request.httpBody = json
        return request
    }
}
