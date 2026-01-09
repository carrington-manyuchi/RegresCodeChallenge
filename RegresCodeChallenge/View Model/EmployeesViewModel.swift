//
//  EmployeesViewModel.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//

import SwiftUI

final class EmployeesViewModel: ObservableObject {
    @Published var employees: Employees = Employees()
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var  employee: Employee?
    
    private let service: EmployeeRepository

    init(service: EmployeeRepository = EmployeeRepositoryImplementation()) {
        self.service = service
    }

    @MainActor
    func fetchEmployees() async {
        isLoading = true
        errorMessage = nil
        let result = await service.fetchEmployees()
        
        switch result {
        case .success(let employeesResponse):
            isLoading = false
            self.employees = employeesResponse
        case .failure(let error):
            isLoading = false
            errorMessage = error.localizedDescription
        }
        
        
    }
    
}
 
