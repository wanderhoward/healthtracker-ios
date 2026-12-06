//
//  ExerciseDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct ExerciseDTO: Decodable {
    let id: Int
    let categoryCode: String
    let methodCode: String
    let focusAreaCode: String
    let name: String
    let title: String?
    let summary: String?
    let videoURL: String?

    func toDomain(
        exerciseCategories: [ExerciseCategory],
        exerciseMethods: [ExerciseMethod],
        focusAreas: [FocusArea]
    ) throws -> Exercise {
        let findExerciseCategory = exerciseCategories.first { exerciseCategory in
            exerciseCategory.code == self.categoryCode
        }

        guard let findExerciseCategory else {
            throw ExerciseDataError.exerciseCategoryNotFound("Exercise Category code is invalid value : \(categoryCode)")
        }

        let findExerciseMethod = exerciseMethods.first { exerciseMethod in
            exerciseMethod.code == self.methodCode
        }

        guard let findExerciseMethod else {
            throw ExerciseDataError.exerciseMethodNotFound("Exercise Method code is invalid value : \(methodCode)")
        }

        let findFocusArea = focusAreas.first { focusArea in
            focusArea.code == self.focusAreaCode
        }

        guard let findFocusArea else {
            throw ExerciseDataError.focusAreaNotFound("Focus Area code is invalid value : \(focusAreaCode)")
        }

        return Exercise(
            id: id,
            category: findExerciseCategory,
            method: findExerciseMethod,
            focusArea: findFocusArea,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL
        )
    }
}
