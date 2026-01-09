//
//  EmployeesRowView.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//

import SwiftUI

struct EmployeeRowView: View {
   let employee: Employee
    
    var body: some View {
        HStack {
            AsyncImage(url: URL(string: employee.avatar)) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
            } placeholder: {
               Image(systemName: "person.circle")
                    .foregroundStyle(.green)
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .background(RoundedRectangle(cornerRadius: 25))
            }
            VStack(alignment: .leading) {
                Text("\(employee.firstName) \(employee.lastName)")
                    .font(.headline)
                Text("\(employee.email)")
                    .font(.subheadline)
            }
        }
    }
}

#Preview {
    EmployeeRowView(employee: Employee.init(id: 1, email: "test@test.com", firstName: "Test", lastName: "User", avatar: ""))
}
