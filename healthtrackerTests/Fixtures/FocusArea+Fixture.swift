//
//  FocusArea+Fixture.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
@testable import healthtracker

extension FocusArea {
    static var sample: FocusArea = make()

    static var samples: [FocusArea] = makes()

    static func make(code: String = "GLUTE", name: String = "둔근") -> FocusArea {
        FocusArea(code: code, name: name)
    }

    static func makes(code: String = "GLUTE", name: String = "둔근") -> [FocusArea] {
        [
            make(code: code, name: name),
            FocusArea(code: "ILIOPSOAS", name: "장요근"),
            FocusArea(code: "LUMBAR_STABILITY", name: "허리 안정화")
        ]
    }
}
