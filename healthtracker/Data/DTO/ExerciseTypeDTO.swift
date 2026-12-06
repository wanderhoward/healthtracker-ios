//
//  ExerciseTypeDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct ExerciseTypeDTO: Decodable {
    let id: Int
    let name: String
    
    func toDomain() -> ExerciseType {
        ExerciseType(id: id, name: name)
    }
}
