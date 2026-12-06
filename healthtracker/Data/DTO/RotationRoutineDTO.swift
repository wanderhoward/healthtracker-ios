//
//  RotationRoutineDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

struct RotationRoutineDTO: Decodable {
    let id: Int
    let code: String
    let name: String
    let focus: String
    let program: String
}
