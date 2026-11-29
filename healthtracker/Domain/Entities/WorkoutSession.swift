//
//  WorkOutSession.swift
//  healthtracker
//
//  Created by Dongwook Park on 7/21/26.
//

import Foundation

struct WorkoutSession {
    let date: Date
    let rotationType: RotationType
    var logs: [ExerciseLog]
    
    mutating func addLog(_ log: ExerciseLog) throws {
        guard rotationType.exercises.contains(where: { $0.name == log.exerciseName} ) else {
            throw ValidationError.illegalExercise
        }
        
        if log.sets.contains(where: { $0.reps < 0 }) {
            throw ValidationError.negativeValue
        }
        
        logs.append(log)
    }
}
