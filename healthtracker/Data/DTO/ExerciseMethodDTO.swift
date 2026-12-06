//
//  ExerciseMethodDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct ExerciseMethodDTO: Decodable {
    let id: Int
    let code: String
    let name: String
    let usesSets: Bool
    let usesReps: Bool
    let usesSeconds: Bool
    let usesWeight: Bool
    let usesRpe: Bool

    func toDomain() -> ExerciseMethod {
        ExerciseMethod(id: id, code: code, name: name, usesSets: usesSets, usesReps: usesReps,
                       usesSeconds: usesSeconds, usesWeight: usesWeight, usesRpe: usesRpe)
    }
}
