//
//  ResourceDataLoader.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation

struct ResourceDataLoader {
    var bundle: Bundle = .main
    
    func exercises() throws -> [Exercise] {
        guard let url = bundle.url(forResource: "Exercises", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("Exercises.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decodeExercises(data)
    }
    
    func exerciseCategories() throws -> [ExerciseCategory] {
        guard let url = bundle.url(forResource: "ExerciseCategories", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("ExerciseCategories.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decodeExerciseCategories(data)
    }
    
    func rotationRoutines() throws -> [RotationRoutine] {
        guard let url = bundle.url(forResource: "RotationRoutines", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("RotationRoutines.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decode(data)
    }
    
    static func decodeExercises(_ data: Data) throws -> [Exercise] {
        let exerciseCategories = exerciseCategories()
        
        let dtos = try JSONDecoder().decode([ExerciseDTO].self, from: data)
        return dtos.map { $0.toDomain(exerciseCategories: exerciseCategories) }
    }
    
    static func decodeExerciseCategories(_ data: Data) throws -> [ExerciseCategory] {
        let dtos = try JSONDecoder().decode([ExerciseCategoryDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
    
    static func decodeRotationRoutines(_ data: Data) throws -> [RotationRoutine] {
        let dtos = try JSONDecoder().decode([RotationRoutineDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
}


