//
//  RotationRoutineDataLoader.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation

struct RotationRoutineDataLoader {
    var bundle: Bundle = .main
    
    func rotationRoutines(
        focusAreas: [FocusArea],
        trainingPrograms: [TrainingProgram],
        sectionKinds: [SectionKind],
        exercises: [Exercise]
    ) throws -> [RotationRoutine] {
        guard let url = bundle.url(forResource: "RotationRoutines", withExtension: "json") else {
            throw ResourceDataError.fileNotFound("RotationRoutines.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decode(
            data: data,
            focusAreas: focusAreas,
            trainingPrograms: trainingPrograms,
            sectionKinds: sectionKinds,
            exercises: exercises,
        )
    }
    
    static func decode(
        data: Data,
        focusAreas: [FocusArea],
        trainingPrograms: [TrainingProgram],
        sectionKinds: [SectionKind],
        exercises: [Exercise]
     ) throws -> [RotationRoutine] {
        let dtos = try JSONDecoder().decode([RotationRoutineDTO].self, from: data)
         return try dtos.map {
             try $0.toDomain(
                focusAreas: focusAreas,
                trainingPrograms: trainingPrograms,
                sectionKinds: sectionKinds,
                exercises: exercises,
             )
         }
    }
}


