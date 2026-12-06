//
//  ResourceDataLoader.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation

struct ExerciseCategoryDataLoader {
    var bundle: Bundle = .main
    
    func exerciseCategories() throws -> [ExerciseCategory] {
        guard let url = bundle.url(forResource: "ExerciseCategories", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("ExerciseCategories.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decodeExerciseCategories(data)
    }
    
    static func decodeExerciseCategories(_ data: Data) throws -> [ExerciseCategory] {
        let dtos = try JSONDecoder().decode([ExerciseCategoryDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
}


