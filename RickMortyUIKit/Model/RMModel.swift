//
//  RMModel.swift
//  RickMortyUIKit
//
//  Created by Vinay Goud Mothkula on 2/24/26.
//
import Foundation
struct RMResponse: Codable {
    let results: [RMModel]?
}

struct RMModel: Codable {
    let name: String?
    let image: String?
    let species: String?
    let status: String?
    let origin: OriginModel?
    let type: String?
    let created: String?
}

struct OriginModel: Codable {
    let name: String?
    let url: String?
}

