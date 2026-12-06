//
//  SectionKindDataLoader.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation

struct SectionKindDataLoader {
    var bundle: Bundle = .main
    
    func sectionKinds() throws -> [SectionKind] {
        guard let url = bundle.url(forResource: "SectionKinds", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("SectionKinds.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decode(data)
    }
    
    static func decode(_ data: Data) throws -> [SectionKind] {
        let dtos = try JSONDecoder().decode([SectionKindDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
}


