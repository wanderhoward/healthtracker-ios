//
//  SectionKindDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct SectionKindDTO: Decodable {
    let code: String
    let name: String

    func toDomain() -> SectionKind {
        SectionKind(code: code, name: name)
    }
}
