//
//  APICallService.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//

import Foundation

protocol APICallService {
    var apiKey: String { get }
    func fetchResources<T: Decodable>(url: URL) async -> Result<T, APIError>
}

extension APICallService {
    var apiKey: String {
        return "reqres-free-v1"
    }
    
    func fetchResources<T: Decodable>(url: URL) async  -> Result<T, APIError> {
        await performRequest(url: url, method: "GET", body: nil)
    }
    
    private func performRequest<T: Decodable> (url: URL, method: String, body: Data?) async -> Result<T, APIError> {
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = body
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue(apiKey, forHTTPHeaderField: "X-API-Key")
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                return .failure(.requestFailed(nil))
            }
            
            switch httpResponse.statusCode {
            case 200..<300:
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                
                do {
                    let decodedData = try decoder.decode(T.self, from: data)
                    return .success(decodedData)
                } catch {
                    return .failure(.decodedError)
                }
            case 401:
                return .failure(.unauthorized)
            case 500...599:
                return .failure(.serverError)
                
            default:
                return .failure(.requestFailed(httpResponse.statusCode))
            }
        } catch {
            return .failure(.requestFailed(nil))
        }
    }
}
