//
//  Employee.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//

import Foundation


struct Employee: Codable, Identifiable {
    let id: Int
    let email, firstName, lastName: String
    let avatar: String

    enum CodingKeys: String, CodingKey {
        case id, email
        case firstName = "first_name"
        case lastName = "last_name"
        case avatar
    }
}

let sampleData: Employee = Employee(
    id: 1,
    email: "carrington.manyuchi@yahoo.co.uk",
    firstName: "Carrington",
    lastName: "Manyuchi",
    avatar: "avatar.png"
)
