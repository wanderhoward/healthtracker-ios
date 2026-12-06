//
//  ExerciseCategoryDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct ExerciseCategoryDTO: Decodable {
    let code: String
    let name: String

    func toDomain() -> ExerciseCategory {
        ExerciseCategory(code: code, name: name)
    }
}
