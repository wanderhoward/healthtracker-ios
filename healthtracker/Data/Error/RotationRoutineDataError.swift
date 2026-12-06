//
//  RotationRoutineDataError.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

enum RotationRoutineDataError: Error, Equatable {
    case focusAreaNotFound(String)
    case trainingProgramNotFound(String)
}
