//
//  WorkOutSession.swift
//  healthtracker
//
//  Created by Dongwook Park on 7/21/26.
//

import Foundation

struct WorkoutSession {
    let date: Date
    let routine: RotationRoutine
    var logs: [ExerciseLog]
    
    mutating func addLog(_ log: ExerciseLog) {
        logs.append(log)
    }
}
