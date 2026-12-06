//
//  ExerciseMethod+Fixture.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
@testable import healthtracker

extension ExerciseMethod {
    static var sample: ExerciseMethod = make()

    static var samples: [ExerciseMethod] = makes()

    static func make(
        code: String = "REPS",
        name: String = "횟수형",
        usesSets: Bool = true,
        usesReps: Bool = true,
        usesSeconds: Bool = false,
        usesWeight: Bool = true,
        usesRpe: Bool = false
    ) -> ExerciseMethod {
        ExerciseMethod(
            code: code,
            name: name,
            usesSets: usesSets,
            usesReps: usesReps,
            usesSeconds: usesSeconds,
            usesWeight: usesWeight,
            usesRpe: usesRpe
        )
    }

    static func makes(
        code: String = "REPS",
        name: String = "횟수형",
        usesSets: Bool = true,
        usesReps: Bool = true,
        usesSeconds: Bool = false,
        usesWeight: Bool = true,
        usesRpe: Bool = false
    ) -> [ExerciseMethod] {
        [
            make(
                code: code,
                name: name,
                usesSets: usesSets,
                usesReps: usesReps,
                usesSeconds: usesSeconds,
                usesWeight: usesWeight,
                usesRpe: usesRpe
            ),
            ExerciseMethod(
                code: "HOLD",
                name: "시간 유지형",
                usesSets: true,
                usesReps: false,
                usesSeconds: true,
                usesWeight: true,
                usesRpe: false
            ),
            ExerciseMethod(
                code: "CARDIO",
                name: "지속 시간+강도형",
                usesSets: false,
                usesReps: false,
                usesSeconds: true,
                usesWeight: false,
                usesRpe: true
            )
        ]
    }
}
