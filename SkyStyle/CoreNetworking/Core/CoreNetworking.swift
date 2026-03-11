//
//  CoreNetworking.swift
//  SkyStyle
//
//  Created by Ferid on 28.02.26.
//

import Foundation
import Alamofire

class CoreNetworking {
    func request<T: Codable>(url: String,
                method: HTTPMethod = .get,
//                parameters: Parameters? = nil,
//                encoder: ParameterEncoder = JSONParameterEncoder.default,
//                headers: HTTPHeaders? = nil,
                completion: @escaping ((T?, String?) -> Void)) {


        AF.request(url,
                   method: method,
//                   parameters: parameters,
//                   encoder: encoder ,
//                   headers: headers
        ).responseDecodable(of: T.self) { response in
            switch response.result {
            case .success(let data):
                completion(data, nil)
            case .failure(let error):
                completion(nil, error.localizedDescription)
            }
        }
    }
}
