//
//  ValidationError.swift
//  healthtracker
//
//  Created by Dongwook Park on 7/21/26.
//

enum ValidationError: Error {
    case negativeValue
    case tooHigh
    case illegalExercise
}
