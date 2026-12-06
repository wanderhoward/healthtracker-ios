//
//  FocusAreaDataLoader.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation

struct FocusAreaDataLoader {
    var bundle: Bundle = .main
    
    func focusAreas() throws -> [FocusArea] {
        guard let url = bundle.url(forResource: "FocusAreas", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("FocusAreas.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decode(data)
    }
    
    static func decode(_ data: Data) throws -> [FocusArea] {
        let dtos = try JSONDecoder().decode([FocusAreaDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
}


