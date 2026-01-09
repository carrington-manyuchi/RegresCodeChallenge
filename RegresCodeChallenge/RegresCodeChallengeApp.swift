//
//  RegresCodeChallengeApp.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//

import SwiftUI

@main
struct RegresCodeChallengeApp: App {
    var body: some Scene {
        WindowGroup {
            EmployeesView(employeesViewModel: EmployeesViewModel())
        }
    }
}
