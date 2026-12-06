//
//  TrainingProgramDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct TrainingProgramDTO: Decodable {
    let code: String
    let name: String

    func toDomain() -> TrainingProgram {
        TrainingProgram(code: code, name: name)
    }
}
