//
//  RotationRoutine+Fixture.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/5/26.
//

import Foundation
@testable import healthtracker

extension RotationRoutine {
    static var sample: RotationRoutine = make()

    static var samples: [RotationRoutine] = makes()

    static func make(
        id: Int = 1,
        name: String = "테스트 루틴",
        focus: FocusArea = FocusArea(code: "TEST", name: "테스트"),
        program: TrainingProgram = TrainingProgram(code: "TEST", name: "테스트"),
        sections: [RotationSection] = []
    ) -> RotationRoutine {
        RotationRoutine(
            id: id,
            name: name,
            focus: focus,
            program: program,
            sections: sections
        )
    }

    static func makes(
        id: Int = 1,
        name: String = "테스트 루틴",
        focus: FocusArea = FocusArea(code: "TEST", name: "테스트"),
        program: TrainingProgram = TrainingProgram(code: "TEST", name: "테스트"),
        sections: [RotationSection] = []
    ) -> [RotationRoutine] {
        [
            make(
                id: id,
                name: name,
                focus: focus,
                program: program,
                sections: sections
            ),
            make(
                id: 2,
                name: "테스트 루틴 2",
                focus: FocusArea.samples[1],
                program: program
            ),
            make(
                id: 3,
                name: "테스트 루틴 3",
                focus: FocusArea.samples[2],
                program: program
            )
        ]
    }
}
