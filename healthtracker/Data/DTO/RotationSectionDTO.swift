//
//  RotationSectionDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct RotationSectionDTO: Decodable {
    let id: Int
    let name: String
    let sectionKindCode: String
    let sectionExercises: [SectionExerciseDTO]
    let order: Int
    
    func toDomain(sectionKinds: [SectionKind], exercises: [Exercise]) throws -> RotationSection {
        let findSectionKind = sectionKinds.first { sectionKind in
            sectionKind.code == self.sectionKindCode
        }

        guard let findSectionKind else {
            throw RotationSectionDataError.sectionKindNotFound("Section Kind Code is invalid value : \(sectionKindCode)")
        }
        
        let convertedSectionExercises = try sectionExercises
            .map { sectionExerciseDTO in
                try sectionExerciseDTO.toDomain(exercises: exercises)
            }
            .sorted { $0.order < $1.order }
        
        return RotationSection(
            id: id,
            name: name,
            sectionKind: findSectionKind,
            sectionExercises: convertedSectionExercises,
            order: order
        )
    }
}
