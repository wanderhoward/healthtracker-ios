//
//  RotationSectionDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct RotationSectionDTO: Decodable {
    let id: Int
    let name: String
    let kindCode: String
    let order: Int
    let exercises: [SectionExerciseDTO]
}
