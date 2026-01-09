//
//  ContentView.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//

import SwiftUI

struct EmployeesView: View {
    @StateObject var employeesViewModel: EmployeesViewModel
    @State private var isLoading = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(employeesViewModel.employees.data ?? []) { employee in
                    EmployeeRowView(employee: employee)
                } 
            }
            .navigationTitle("Employees")
            .overlay { 
                if employeesViewModel.isLoading {
                    ProgressView("Loading...")
                }
            }
        }
        .task {
            await employeesViewModel.fetchEmployees()
        }
        .alert("Error", isPresented: .constant(employeesViewModel.errorMessage != nil)) {
            Button("OK", role: .cancel) { }
        } message: {
            if let errorMessage = employeesViewModel.errorMessage {
                Text(errorMessage)
            }
        }
    }
}

#Preview {
    EmployeesView(employeesViewModel: EmployeesViewModel())
}
