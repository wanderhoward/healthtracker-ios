//
//  ExerciseDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct ExerciseDTO: Decodable {
    let id: Int
    let typeId: Int
    let methodId: Int
    let name: String
    let title: String?
    let summary: String?
    let videoURL: String?

    func toDomain(exerciseTypes: [ExerciseType], exerciseMethods: [ExerciseMethod]) throws -> Exercise {
        let findExerciseType = exerciseTypes.first { exerciseType in
            exerciseType.id == self.typeId
        }

        guard let findExerciseType else {
            throw ExerciseDataError.exerciseTypeNotFound("Exercise Type ID is invalid value : \(typeId)")
        }

        let findExerciseMethod = exerciseMethods.first { exerciseMethod in
            exerciseMethod.id == self.methodId
        }

        guard let findExerciseMethod else {
            throw ExerciseDataError.exerciseMethodNotFound("Exercise Method ID is invalid value : \(methodId)")
        }

        return Exercise(id: id, type: findExerciseType, method: findExerciseMethod, name: name, title: title, summary: summary, videoURL: videoURL)
    }
}
