//
//  RoutineDataError.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

enum RoutineDataError: Error, Equatable {
    case exerciseNotFound(String)
    case invalidRange(String)
    case methodMismatch(String)
}
