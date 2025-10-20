//
//  APIError.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//

import Foundation

enum APIError: Error, LocalizedError {
    case invalidURL
    case requestFailed(Int?)
    case decodedError
    case unauthorized
    case serverError
    case networkError
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return NSLocalizedString("The provided URL is not valid", comment: "Invalid URL")
            
        case .requestFailed( let statusCode):
            if let statusCode = statusCode {
                return NSLocalizedString("Request failed with status code: \(statusCode)", comment: "Request failure")
            }
            return NSLocalizedString("The request has failed to complete. Please try again", comment: "Request failure")
            
        case .decodedError:
            return NSLocalizedString("Failed to decode the response", comment: "Decoding error")
            
        case .unauthorized:
            return NSLocalizedString("Authentication failed", comment: "Unauthorized")
        case .serverError:
            return NSLocalizedString("Server error occurred", comment: "Server error")
        case .networkError:
            return NSLocalizedString("No internet connection available", comment: "Network error")
        }
    }
}
