//
//  InputSetViewModel.swift
//  healthtracker
//
//  Created by wanderhoward on 12/4/26.
//
import Foundation
import Observation

@Observable
final class InputSetViewModel {
    var workOutSession: WorkoutSession
    var exercise: ExerciseDefinition
    
    var reps: Int = 0
    var weight: Double?
    var painLevel: Int?
    
    var errorMessage: String?
    
    init(workOutSession: WorkoutSession, exercise: ExerciseDefinition) {
        self.workOutSession = workOutSession
        self.exercise = exercise
    }
}
