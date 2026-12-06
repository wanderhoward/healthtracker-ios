//
//  ExerciseMethodDataLoader.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation

struct ExerciseMethodDataLoader {
    var bundle: Bundle = .main
    
    func exerciseMethods() throws -> [ExerciseMethod] {
        guard let url = bundle.url(forResource: "ExerciseMethods", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("ExerciseMethods.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decode(data)
    }
    
    static func decode(_ data: Data) throws -> [ExerciseMethod] {
        let dtos = try JSONDecoder().decode([ExerciseMethodDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
}


