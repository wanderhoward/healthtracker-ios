//
//  ExerciseDataError.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

enum ExerciseDataError: Error, Equatable {
    case exerciseCategoryNotFound(String)
    case exerciseMethodNotFound(String)
    case focusAreaNotFound(String)
}
