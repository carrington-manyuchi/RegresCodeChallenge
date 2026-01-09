//
//  Employees.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//


import Foundation

struct Employees: Decodable {
    let page, perPage, total, totalPages: Int?
    let data: [Employee]?
    let support: Support?

    enum CodingKeys: String, CodingKey {
        case page
        case perPage = "per_page"
        case total
        case totalPages = "total_pages"
        case data, support
    }
    
    init() {
        self.page = nil
        self.perPage = nil
        self.total = nil
        self.totalPages = nil
        self.data = nil
        self.support = nil
    }
    
    init(page: Int? = nil, perPage: Int? = nil, total: Int? = nil, totalPages: Int? = nil, data: [Employee]? = nil, support: Support? = nil) {
        self.page = page
        self.perPage = perPage
        self.total = total
        self.totalPages = totalPages
        self.data = data
        self.support = support
    }
}

struct Support: Codable {
    let url: String
    let text: String
}
