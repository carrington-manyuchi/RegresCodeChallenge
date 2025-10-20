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
}
