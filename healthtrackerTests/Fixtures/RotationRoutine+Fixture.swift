//
//  RotationRoutine+Fixture.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/5/26.
//

import Foundation

@testable import healthtracker

extension RotationRoutine {
    static var sample: RotationRoutine = RotationRoutine(id: 1, name: "테스트 루틴", focus: FocusArea(code: "TEST", name: "테스트"), program: TrainingProgram(code: "TEST", name: "테스트"), sections: [])
}
