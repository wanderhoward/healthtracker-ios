//
//  ExerciseDataError.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

enum ExerciseDataError: Error, Equatable {
    case exerciseTypeNotFound(String)
    case exerciseMethodNotFound(String)
}
