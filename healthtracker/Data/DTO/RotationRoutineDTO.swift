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
    let trainingProgramCode: String
    let sections: [RotationSectionDTO]
    
    func toDomain(
        focusAreas: [FocusArea],
        trainingPrograms: [TrainingProgram],
        sectionKinds: [SectionKind],
        exercises: [Exercise]
    ) throws -> RotationRoutine {
        let findFocusArea = focusAreas.first { focusArea in
            focusArea.code == self.focusAreaCode
        }

        guard let findFocusArea else {
            throw RotationRoutineDataError.focusAreaNotFound("Focus Area Code is invalid value : \(focusAreaCode)")
        }
        
        let findTrainingProgram = trainingPrograms.first { trainingProgram in
            trainingProgram.code == self.trainingProgramCode
        }

        guard let findTrainingProgram else {
            throw RotationRoutineDataError.trainingProgramNotFound("Training Program Code is invalid value : \(trainingProgramCode)")
        }
        
        let convertedSections = try sections
            .map { section in
                try section.toDomain(sectionKinds: sectionKinds, exercises: exercises)
            }
            .sorted { $0.order < $1.order }
        
        return RotationRoutine(
            id: id,
            name: name,
            focus: findFocusArea,
            program: findTrainingProgram,
            sections: convertedSections
        )
    }
}
