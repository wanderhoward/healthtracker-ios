//
//  RotationRoutineDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct RotationRoutineDTO: Decodable {
    let id: Int
    let name: String
    let focusAreaCode: String
    let programCode: String
    let sections: [RotationSectionDTO]
}
