//
//  TrainingProgramDataLoader.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation

struct TrainingProgramDataLoader {
    var bundle: Bundle = .main
    
    func trainingPrograms() throws -> [TrainingProgram] {
        guard let url = bundle.url(forResource: "TrainingPrograms", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("TrainingPrograms.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decode(data)
    }
    
    static func decode(_ data: Data) throws -> [TrainingProgram] {
        let dtos = try JSONDecoder().decode([TrainingProgramDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
}


