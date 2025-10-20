//
//  Employees.swift
//  RegresCodeChallenge
//
//  Created by Manyuchi, Carrington C on 2025/10/20.
//

import Foundation

struct Employees: Codable {
    
    let page, perPage, total, totalPages: Int?
    let data: [Eemployee]?
    let support: Support?
    let meta: Meta

    enum CodingKeys: String, CodingKey {
        case page
        case perPage = "per_page"
        case total
        case totalPages = "total_pages"
        case data, support
        case meta = "_meta"
    }
}

struct Meta: Codable {
    let poweredBy: String
    let upgradeURL, docsURL, templateGallery: String
    let message: String
    let features: [String]
    let upgradeCta: String

    enum CodingKeys: String, CodingKey {
        case poweredBy = "powered_by"
        case upgradeURL = "upgrade_url"
        case docsURL = "docs_url"
        case templateGallery = "template_gallery"
        case message, features
        case upgradeCta = "upgrade_cta"
    }
}

// MARK: - Support
struct Support: Codable {
    let url: String
    let text: String
}
