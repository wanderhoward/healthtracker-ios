//
//  SectionExerciseDataError.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

enum SectionExerciseDataError: Error, Equatable {
    case exerciseNotFound(String)
    case invalidRange(String)
    case methodMismatch(String)
}
