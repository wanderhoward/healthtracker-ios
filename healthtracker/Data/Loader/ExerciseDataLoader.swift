//
//  ExerciseDataLoader.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation

struct ExerciseDataLoader {
    var bundle: Bundle = .main
    
    func exercises(
        exerciseCategories: [ExerciseCategory],
        exerciseMethods: [ExerciseMethod],
        focusAreas: [FocusArea]
    ) throws -> [Exercise] {
        guard let url = bundle.url(forResource: "Exercises", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("Exercises.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decode(
            data: data,
            exerciseCategories: exerciseCategories,
            exerciseMethods: exerciseMethods,
            focusAreas: focusAreas,
        )
    }
    
    static func decode(
        data: Data,
        exerciseCategories: [ExerciseCategory],
        exerciseMethods: [ExerciseMethod],
        focusAreas: [FocusArea]
     ) throws -> [Exercise] {
        let dtos = try JSONDecoder().decode([ExerciseDTO].self, from: data)
         return try dtos.map {
             try $0.toDomain(
                exerciseCategories: exerciseCategories,
                exerciseMethods: exerciseMethods,
                focusAreas: focusAreas
             )
         }
    }
}


