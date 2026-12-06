//
//  FocusAreaDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct FocusAreaDTO: Decodable {
    let code: String
    let name: String

    func toDomain() -> FocusArea {
        FocusArea(code: code, name: name)
    }
}
