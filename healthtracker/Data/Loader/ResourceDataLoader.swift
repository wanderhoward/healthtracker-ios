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
    
    func exerciseTypes() throws -> [ExerciseType] {
        guard let url = bundle.url(forResource: "ExerciseTypes", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("ExerciseTypes.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decodeExerciseTypes(data)
    }
    
    func rotationRoutines() throws -> [RotationRoutine] {
        guard let url = bundle.url(forResource: "RotationRoutines", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("RotationRoutines.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decode(data)
    }
    
    static func decodeExercises(_ data: Data) throws -> [Exercise] {
        let exerciseTypes = exerciseTypes()
        
        let dtos = try JSONDecoder().decode([ExerciseDTO].self, from: data)
        return dtos.map { $0.toDomain(exerciseTypes: exerciseTypes) }
    }
    
    static func decodeExerciseTypes(_ data: Data) throws -> [ExerciseType] {
        let dtos = try JSONDecoder().decode([ExerciseTypeDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
    
    static func decodeRotationRoutines(_ data: Data) throws -> [RotationRoutine] {
        let dtos = try JSONDecoder().decode([RotationRoutineDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
}


