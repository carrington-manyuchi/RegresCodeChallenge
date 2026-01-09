//
//  ServiceCalls.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//

import Foundation

protocol EmployeeRepository {
    func fetchEmployees() async -> Result<Employees, APIError>
}

class EmployeeRepositoryImplementation: EmployeeRepository, NetworkClient {
    
    func fetchEmployees() async -> Result<Employees, APIError> {
        guard let url = URL(string: "https://reqres.in/api/users") else {
            return .failure(.invalidURL)
        }
        return await fetchResources(url: url)
    }
    
}
